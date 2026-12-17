package dao;


import entity.Card;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class CardDaoImpl implements CardDao {
    private final SessionFactory sessionFactory;

    public CardDaoImpl(SessionFactory sessionFactory) {
        this.sessionFactory = sessionFactory;
    }

    @Override
    public List<Card> readAll() {
        return sessionFactory.getCurrentSession()
                .createQuery("SELECT c FROM Card c LEFT JOIN FETCH c.user ORDER BY c.id DESC", Card.class)
                .getResultList();
    }

    @Override
    public List<Card> readAllUserCards(Long id) {
        return sessionFactory.getCurrentSession()
                .createQuery("SELECT c FROM Card c LEFT JOIN FETCH c.user WHERE c.user.id = :id ORDER BY c.id DESC", Card.class)
                .setParameter("id", id)
                .getResultList();
    }

    @Override
    public void add(Card card) {
        sessionFactory.getCurrentSession().persist(card);
    }

    @Override
    public Card read(Long id) {
        return sessionFactory.getCurrentSession()
                .createQuery("SELECT c FROM Card c LEFT JOIN FETCH c.user WHERE c.id = :id", Card.class)
                .setParameter("id", id)
                .uniqueResult();
    }

    @Override
    public void update(Card card) {
        sessionFactory.getCurrentSession().merge(card);
    }

    @Override
    public void delete(Card card) {
        sessionFactory.getCurrentSession().remove(card);
    }

    public SessionFactory getSessionFactory() {
        return sessionFactory;
    }
}
