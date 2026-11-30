from django.test import TestCase
from .models import Aluno

class AlunoTest(TestCase):
    def test_listagem(self):
        Aluno.objects.create(nome='João', curso='ADS')
        resposta = self.client.get('/alunos/?format=json')
        self.assertEqual(resposta.status_code, 200)
        self.assertEqual(resposta.json()[0]['nome'], 'João')
