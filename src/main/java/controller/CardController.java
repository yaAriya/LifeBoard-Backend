package controller;

import exception.CardServiceException;
import mapper.CardFormMapper;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import service.CardService;

@Controller
@RequestMapping("/cards")
public class CardController {
    private final CardService cardService;
    private final CardFormMapper cardFormMapper;

    public CardController(CardService cardService, CardFormMapper cardFormMapper) {
        this.cardService = cardService;
        this.cardFormMapper = cardFormMapper;
    }

    @GetMapping
    public String readAll(Model model) throws CardServiceException {
        model.addAttribute("cards", cardService.readAll());
        return "cards";
    }

    @PostMapping
    public String add(@ModelAttribute CardForm form) throws CardServiceException {
        cardService.add(cardFormMapper.toNewCard(form));
        return "redirect:/cards";
    }

    @GetMapping("/{id}")
    public String read(@PathVariable Long id, Model model) throws CardServiceException {
        model.addAttribute("card", cardService.read(id));
        return "card";
    }

    @PostMapping("/{id}/update")
    public String update(@PathVariable Long id, @ModelAttribute CardForm form) throws CardServiceException {
        cardService.update(cardFormMapper.toUpdateCard(id, form));
        return "redirect:/cards/" + id;
    }

    @PostMapping("/{id}/delete")
    public String delete(@PathVariable Long id) throws CardServiceException {
        cardService.delete(id);
        return "redirect:/cards";
    }
}
