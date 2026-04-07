package ra.edu.session03.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import ra.edu.session03.service.EmployeeService;

@Controller
public class EmployeeController {
    @Autowired
    private EmployeeService employeeService;
    @GetMapping("/employee-list")
public String employees(Model model) {
    model.addAttribute("employees", this.employeeService.getAllEmployees());
    return "employee-list";
    }
}
