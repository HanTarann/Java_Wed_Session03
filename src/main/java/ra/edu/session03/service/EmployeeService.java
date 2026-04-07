package ra.edu.session03.service;

import org.springframework.stereotype.Service;
import ra.edu.session03.model.Employee;

import java.util.List;

@Service
public class EmployeeService {
    public List<Employee> getAllEmployees(){
        List<Employee> employees = List.of(
                new Employee(1, "Tran Khanh An", "IT", 50000000),
                new Employee(2, "Tran Huu Khang", "IT", 8000000),
                new Employee(3, "Tran Ngoc Tan", "IT", 15000000)
        );

        return employees;
    }

}
