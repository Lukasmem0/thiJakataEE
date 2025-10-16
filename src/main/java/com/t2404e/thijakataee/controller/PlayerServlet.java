package com.t2404e.thijakataee.controller;

import com.t2404e.thijakataee.entity.IndexerEntity;
import com.t2404e.thijakataee.entity.Player;
import com.t2404e.thijakataee.helper.MySqlHelper;
import com.t2404e.thijakataee.repository.IndexerRepository;
import com.t2404e.thijakataee.repository.PlayerRepository;
import com.t2404e.thijakataee.repository.impl.MySqlIndexerRepository;
import com.t2404e.thijakataee.repository.impl.MySqlPlayerRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;
import java.util.regex.Pattern;

@WebServlet(name = "PlayerServlet", urlPatterns = {"/players"})
public class PlayerServlet extends HttpServlet {

    private PlayerRepository playerRepo;
    private IndexerRepository indexerRepo;

    @Override
    public void init() throws ServletException {
        MySqlHelper db = MySqlHelper.fromContext(getServletContext());
        playerRepo  = new MySqlPlayerRepository(db);
        indexerRepo = new MySqlIndexerRepository(db);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("players", playerRepo.findAll());
        req.setAttribute("indexers", indexerRepo.findAll());
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        if (action == null) action = "";

        if ("create".equals(action)) {
            handleCreate(req, resp);
        } else if ("update".equals(action)) {
            handleUpdate(req, resp);
        } else if ("delete".equals(action)) {
            handleDelete(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/players");
        }
    }

    private void handleCreate(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        Map<String,String> errors = validate(req);
        if (!errors.isEmpty()) {
            attachAndBack(req, resp, errors);
            return;
        }
        Player p = buildPlayerFromRequest(req);
        playerRepo.insert(p);
        resp.sendRedirect(req.getContextPath() + "/players");
    }

    private void handleUpdate(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        Map<String,String> errors = validate(req);
        String idStr = n(req.getParameter("player_id"));
        if (idStr.isEmpty()) {
            errors.put("player_id", "Missing player_id");
        }
        if (!errors.isEmpty()) {
            attachAndBack(req, resp, errors);
            return;
        }
        Player p = buildPlayerFromRequest(req);
        p.setPlayerId(Integer.parseInt(idStr));
        playerRepo.update(p);
        resp.sendRedirect(req.getContextPath() + "/players");
    }

    private void handleDelete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String idStr = n(req.getParameter("player_id"));
        if (!idStr.isEmpty()) {
            playerRepo.delete(Integer.parseInt(idStr));
        }
        resp.sendRedirect(req.getContextPath() + "/players");
    }

    // ===== Validation theo đề =====
    private Map<String,String> validate(HttpServletRequest req) {
        Map<String,String> errors = new LinkedHashMap<String,String>();
        String name = n(req.getParameter("name"));
        String fullName = n(req.getParameter("full_name"));
        String age = n(req.getParameter("age"));
        String indexIdStr = n(req.getParameter("index_id"));

        if (name.isEmpty()) errors.put("name", "Name is required");
        if (fullName.isEmpty()) errors.put("full_name", "Full name is required");

        if (age.isEmpty()) errors.put("age", "Age is required");
        else if (!Pattern.matches("\\d{1,3}", age)) errors.put("age", "Age must be a number");
        else {
            int a = Integer.parseInt(age);
            if (a < 1 || a > 120) errors.put("age", "Age must be between 1 and 120");
        }

        if (indexIdStr.isEmpty()) errors.put("index_id", "Index is required");
        else {
            try {
                int idx = Integer.parseInt(indexIdStr);
                IndexerEntity i = indexerRepo.findById(idx);
                if (i == null) errors.put("index_id", "Index not found");
            } catch (NumberFormatException ex) {
                errors.put("index_id", "Index id must be a number");
            }
        }
        return errors;
    }

    private Player buildPlayerFromRequest(HttpServletRequest req) {
        Player p = new Player();
        p.setName(n(req.getParameter("name")));
        p.setFullName(n(req.getParameter("full_name")));
        p.setAge(n(req.getParameter("age")));
        p.setIndexId(Integer.parseInt(n(req.getParameter("index_id"))));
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
}
