package com.t2404e.thijakataee.controller;

import com.t2404e.thijakataee.entity.IndexerEntity;
import com.t2404e.thijakataee.entity.Player;
import com.t2404e.thijakataee.helper.MySqlHelper;
import com.t2404e.thijakataee.repository.IndexerRepository;
import com.t2404e.thijakataee.repository.PlayerRepository;
import com.t2404e.thijakataee.repository.impl.MySqlIndexerRepository;
import com.t2404e.thijakataee.repository.impl.MySqlPlayerRepository;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;
import java.util.regex.Pattern;

public class PlayerServlet extends HttpServlet {
    private PlayerRepository playerRepo;
    private IndexerRepository indexerRepo;

    @Override
    public void init() throws ServletException {
        System.out.println("[PlayerServlet] init()");
        MySqlHelper db = MySqlHelper.fromContext(getServletContext());
        playerRepo  = new MySqlPlayerRepository(db);
        indexerRepo = new MySqlIndexerRepository(db);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("[PlayerServlet] doGet /players");
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        req.setAttribute("players", playerRepo.findAll());
        req.setAttribute("indexers", indexerRepo.findAll());
        req.getRequestDispatcher("/index.jsp").forward(req, resp); // hoặc /view.jsp tùy bạn đặt file
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        String action = n(req.getParameter("action"));
        if ("create".equalsIgnoreCase(action)) {
            handleCreate(req, resp);
        } else if ("update".equalsIgnoreCase(action)) {
            handleUpdate(req, resp);
        } else if ("delete".equalsIgnoreCase(action)) {
            handleDelete(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/players");
        }
    }

    private void handleCreate(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        Map<String,String> errors = validate(req);
        if (!errors.isEmpty()) { attachAndBack(req, resp, errors); return; }
        Player p = buildPlayerFromRequest(req);
        playerRepo.insert(p);
        resp.sendRedirect(req.getContextPath() + "/players");
    }

    private void handleUpdate(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        Map<String,String> errors = validate(req);
        String idStr = firstNonEmpty(req.getParameter("player_id"), req.getParameter("playerId"));
        if (isBlank(idStr)) errors.put("player_id", "Missing player_id");
        Integer pid = tryParseInt(idStr);
        if (pid == null) errors.put("player_id", "player_id must be a number");
        if (!errors.isEmpty()) { attachAndBack(req, resp, errors); return; }
        Player p = buildPlayerFromRequest(req);
        p.setPlayerId(pid);
        playerRepo.update(p);
        resp.sendRedirect(req.getContextPath() + "/players");
    }

    private void handleDelete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String idStr = firstNonEmpty(req.getParameter("player_id"), req.getParameter("playerId"));
        Integer pid = tryParseInt(idStr);
        if (pid != null) playerRepo.delete(pid);
        resp.sendRedirect(req.getContextPath() + "/players");
    }

    private Map<String,String> validate(HttpServletRequest req) {
        Map<String,String> errors = new LinkedHashMap<String,String>();
        String name     = firstNonEmpty(req.getParameter("name"));
        String fullName = firstNonEmpty(req.getParameter("full_name"), req.getParameter("fullName"));
        String age      = firstNonEmpty(req.getParameter("age"));
        String indexStr = firstNonEmpty(req.getParameter("index_id"), req.getParameter("indexId"));

        if (isBlank(name)) errors.put("name", "Name is required");
        if (isBlank(fullName)) errors.put("full_name", "Full name is required");

        if (isBlank(age)) errors.put("age", "Age is required");
        else if (!Pattern.matches("\\d{1,3}", age)) errors.put("age", "Age must be a number");
        else {
            int a = Integer.parseInt(age);
            if (a < 1 || a > 120) errors.put("age", "Age must be between 1 and 120");
        }

        if (isBlank(indexStr)) errors.put("index_id", "Index is required");
        else {
            Integer idx = tryParseInt(indexStr);
            if (idx == null) errors.put("index_id", "Index id must be a number");
            else {
                IndexerEntity i = indexerRepo.findById(idx);
                if (i == null) errors.put("index_id", "Index not found");
            }
        }
        return errors;
    }

    private Player buildPlayerFromRequest(HttpServletRequest req) {
        Player p = new Player();
        p.setName(n(req.getParameter("name")));
        p.setFullName(firstNonEmpty(req.getParameter("full_name"), req.getParameter("fullName")));
        p.setAge(n(req.getParameter("age")));
        Integer idx = tryParseInt(firstNonEmpty(req.getParameter("index_id"), req.getParameter("indexId")));
        p.setIndexId(idx == null ? 0 : idx);
        return p;
    }

    private void attachAndBack(HttpServletRequest req, HttpServletResponse resp, Map<String,String> errors)
            throws ServletException, IOException {
        req.setAttribute("errors", errors);
        req.setAttribute("players", playerRepo.findAll());
        req.setAttribute("indexers", indexerRepo.findAll());
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }

    private static String n(String s) { return s == null ? "" : s.trim(); }
    private static boolean isBlank(String s){ return s == null || s.trim().isEmpty(); }
    private static String firstNonEmpty(String... arr){
        if (arr == null) return "";
        for (String s : arr) if (s != null && !s.trim().isEmpty()) return s.trim();
        return "";
    }
    private static Integer tryParseInt(String s){
        if (isBlank(s)) return null;
        try { return Integer.valueOf(s.trim()); } catch (NumberFormatException e){ return null; }
    }
}
