package com.js.bmi;

import com.oreilly.servlet.MultipartRequest;
import com.oreilly.servlet.multipart.DefaultFileRenamePolicy;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/hello-servlet")
public class HelloServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String savePath = request.getServletContext().getRealPath("img");

        MultipartRequest mr = new MultipartRequest(
                request,
                savePath,
                100 * 1024 * 1024,
                "UTF-8",
                new DefaultFileRenamePolicy()
        );

        String name = mr.getParameter("name");
        double height = Double.parseDouble(mr.getParameter("H"));
        double weight = Double.parseDouble(mr.getParameter("W"));

        String pic = mr.getFilesystemName("pic");

        BMI b = Calc.calc(height, weight);

        request.setAttribute("name", name);
        request.setAttribute("pic", pic);
        request.setAttribute("bmi", b);

        request.getRequestDispatcher("output.jsp").forward(request, response);
    }
}