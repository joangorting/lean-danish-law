import DkLaw.Basic
import DkLaw.D.A20210193929
import DkLaw.D.A20220001029
import DkLaw.D.A20230109129
import DkLaw.D.A20240011629
import DkLaw.D.A20240015129
import DkLaw.D.A20240043529
import DkLaw.D.A20240057229
import DkLaw.D.A20250053729
import DkLaw.D.A20250057029
import DkLaw.D.A20250063229
import DkLaw.D.A20260011829

namespace DkLaw.C.B20260118205
open DkLaw

def extRefs_A20210193929_0 : List ExtParaRef := [⟨"§ 5", "A20210193929", "15", 4⟩, ⟨"§ 22", "A20210193929", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20210193929", "17", 1⟩, ⟨"Indledning (hjemmel)", "A20210193929", "17", 5⟩]
def expectedExtFaults_A20210193929_0 : List ParaFault := []
theorem ext_verified_A20210193929_0 : checkExtParaRefsTo DkLaw.D.A20210193929.law extRefs_A20210193929_0 = expectedExtFaults_A20210193929_0 := by decide +kernel

def extRefs_A20220001029_0 : List ExtParaRef := [⟨"§ 14", "A20220001029", "8", 3⟩, ⟨"§ 14", "A20220001029", "8", 4⟩, ⟨"§ 14", "A20220001029", "8", 5⟩, ⟨"§ 14", "A20220001029", "8", 6⟩, ⟨"§ 14", "A20220001029", "8", 8⟩, ⟨"§ 14", "A20220001029", "8", 9⟩, ⟨"§ 14", "A20220001029", "8 a", 4⟩, ⟨"§ 14", "A20220001029", "8 a", 5⟩, ⟨"§ 14", "A20220001029", "8 b", 3⟩, ⟨"§ 14", "A20220001029", "8 c", 0⟩, ⟨"§ 14", "A20220001029", "8 d", 0⟩, ⟨"§ 14", "A20220001029", "8 e", 1⟩, ⟨"§ 14", "A20220001029", "8 e", 3⟩, ⟨"§ 14", "A20220001029", "9", 0⟩, ⟨"§ 14", "A20220001029", "10 a", 1⟩, ⟨"§ 14", "A20220001029", "10 b", 0⟩]
def expectedExtFaults_A20220001029_0 : List ParaFault := []
theorem ext_verified_A20220001029_0 : checkExtParaRefsTo DkLaw.D.A20220001029.law extRefs_A20220001029_0 = expectedExtFaults_A20220001029_0 := by decide +kernel

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20230109129", "112", 3⟩, ⟨"§ 4, stk. 2", "A20230109129", "40", 7⟩, ⟨"§ 4, stk. 3", "A20230109129", "29", 0⟩, ⟨"§ 4, stk. 4", "A20230109129", "102", 1⟩, ⟨"§ 4, stk. 5", "A20230109129", "2", 8⟩, ⟨"§ 18, stk. 1", "A20230109129", "99", 1⟩, ⟨"§ 19, stk. 1", "A20230109129", "29", 0⟩, ⟨"§ 19, stk. 1", "A20230109129", "56", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "99", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "112", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "113", 1⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := [⟨"§ 4, stk. 5", "A20230109129 § 2, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

def extRefs_A20240011629_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20240011629", "2", 1⟩, ⟨"§ 10, stk. 1", "A20240011629", "2", 2⟩, ⟨"§ 10, stk. 1", "A20240011629", "3", 0⟩, ⟨"§ 10, stk. 1", "A20240011629", "4", 0⟩, ⟨"§ 10, stk. 1", "A20240011629", "14 a", 1⟩, ⟨"§ 10, stk. 1", "A20240011629", "14 a", 2⟩, ⟨"§ 10, stk. 1", "A20240011629", "15", 2⟩, ⟨"§ 10, stk. 1", "A20240011629", "17", 1⟩, ⟨"§ 10, stk. 1", "A20240011629", "21", 2⟩, ⟨"§ 10, stk. 1", "A20240011629", "21", 5⟩, ⟨"§ 10, stk. 2", "A20240011629", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240011629", "17 a", 0⟩]
def expectedExtFaults_A20240011629_0 : List ParaFault := []
theorem ext_verified_A20240011629_0 : checkExtParaRefsTo DkLaw.D.A20240011629.law extRefs_A20240011629_0 = expectedExtFaults_A20240011629_0 := by decide +kernel

def extRefs_A20240015129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240015129", "27", 0⟩]
def expectedExtFaults_A20240015129_0 : List ParaFault := []
theorem ext_verified_A20240015129_0 : checkExtParaRefsTo DkLaw.D.A20240015129.law extRefs_A20240015129_0 = expectedExtFaults_A20240015129_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240043529", "131", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 17", "A20240057229", "29", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20250053729_0 : List ExtParaRef := [⟨"§ 8", "A20250053729", "2", 4⟩, ⟨"§ 8", "A20250053729", "2", 5⟩, ⟨"§ 8", "A20250053729", "4", 1⟩, ⟨"§ 8", "A20250053729", "6 b", 7⟩, ⟨"§ 8", "A20250053729", "6 b", 8⟩, ⟨"§ 8", "A20250053729", "6 b", 9⟩, ⟨"§ 8", "A20250053729", "6 c", 0⟩, ⟨"§ 8", "A20250053729", "6 d", 0⟩, ⟨"§ 8", "A20250053729", "7", 2⟩, ⟨"§ 8", "A20250053729", "7", 4⟩, ⟨"§ 8", "A20250053729", "8", 0⟩, ⟨"§ 8", "A20250053729", "10", 0⟩, ⟨"§ 8", "A20250053729", "12", 4⟩, ⟨"Indledning (hjemmel)", "A20250053729", "31", 0⟩]
def expectedExtFaults_A20250053729_0 : List ParaFault := []
theorem ext_verified_A20250053729_0 : checkExtParaRefsTo DkLaw.D.A20250053729.law extRefs_A20250053729_0 = expectedExtFaults_A20250053729_0 := by decide +kernel

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20250057029", "1 a", 0⟩, ⟨"§ 6, stk. 3", "A20250057029", "3", 2⟩, ⟨"§ 6, stk. 3", "A20250057029", "153 a", 2⟩, ⟨"§ 20, stk. 2", "A20250057029", "130", 0⟩, ⟨"§ 20, stk. 2", "A20250057029", "130 a", 0⟩, ⟨"§ 20, stk. 2", "A20250057029", "131", 0⟩, ⟨"§ 20, stk. 2", "A20250057029", "152 b", 3⟩, ⟨"§ 20, stk. 8", "A20250057029", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20250057029", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "152", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "152 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153", 2⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153 a", 3⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153 a", 4⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153 a", 5⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := [⟨"§ 20, stk. 2", "A20250057029 § 152 b", "missing_para"⟩]
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

def extRefs_A20250063229_0 : List ExtParaRef := [⟨"§ 12", "A20250063229", "31", 0⟩]
def expectedExtFaults_A20250063229_0 : List ParaFault := []
theorem ext_verified_A20250063229_0 : checkExtParaRefsTo DkLaw.D.A20250063229.law extRefs_A20250063229_0 = expectedExtFaults_A20250063229_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 7", "A20260011829", "32 a", 2⟩, ⟨"§ 7", "A20260011829", "52 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20260118205
