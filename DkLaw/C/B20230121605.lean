import DkLaw.Basic
import DkLaw.D.A20150123729
import DkLaw.D.A20240025429
import DkLaw.D.A20240028029
import DkLaw.D.A20260020629
import DkLaw.D.A20260045329
import DkLaw.D.A20260064129
import DkLaw.D.A20260066729
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.A20260080829
import DkLaw.D.B20260004605
import DkLaw.D.B20260056405

namespace DkLaw.C.B20230121605
open DkLaw

def extRefs_A20150123729_0 : List ExtParaRef := [⟨"§ 140, stk. 3", "A20150123729", "37", 0⟩, ⟨"§ 140, stk. 3", "A20150123729", "38", 0⟩]
def expectedExtFaults_A20150123729_0 : List ParaFault := []
theorem ext_verified_A20150123729_0 : checkExtParaRefsTo DkLaw.D.A20150123729.law extRefs_A20150123729_0 = expectedExtFaults_A20150123729_0 := by decide +kernel

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240025429", "52", 0⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := []
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20240028029", "31", 3⟩, ⟨"§ 7, stk. 1", "A20240028029", "9", 0⟩, ⟨"§ 7, stk. 2", "A20240028029", "27", 2⟩, ⟨"§ 8, stk. 1", "A20240028029", "9", 0⟩, ⟨"§ 8, stk. 2", "A20240028029", "9", 0⟩, ⟨"§ 15, stk. 1", "A20240028029", "17", 0⟩, ⟨"§ 36", "A20240028029", "164", 0⟩, ⟨"§ 41, stk. 2", "A20240028029", "30", 0⟩, ⟨"§ 43", "A20240028029", "27", 2⟩, ⟨"§ 43", "A20240028029", "27", 3⟩, ⟨"§ 44, stk. 1", "A20240028029", "34", 0⟩, ⟨"§ 44, stk. 3", "A20240028029", "96", 0⟩, ⟨"§ 44, stk. 3", "A20240028029", "97 a", 0⟩, ⟨"§ 44, stk. 3", "A20240028029", "97 b", 0⟩, ⟨"§ 44, stk. 4", "A20240028029", "27", 2⟩, ⟨"§ 44, stk. 4", "A20240028029", "27", 3⟩, ⟨"§ 46, stk. 1", "A20240028029", "35", 0⟩, ⟨"§ 46, stk. 1", "A20240028029", "27", 2⟩, ⟨"§ 46, stk. 1", "A20240028029", "27", 3⟩, ⟨"§ 47, stk. 1", "A20240028029", "32", 2⟩, ⟨"§ 49, stk. 3", "A20240028029", "27", 2⟩, ⟨"§ 53, stk. 1", "A20240028029", "46", 0⟩, ⟨"§ 55, stk. 2", "A20240028029", "95", 4⟩, ⟨"§ 60, stk. 4", "A20240028029", "54", 0⟩, ⟨"§ 105, stk. 1", "A20240028029", "90", 0⟩, ⟨"§ 120", "A20240028029", "155", 0⟩, ⟨"§ 120", "A20240028029", "158", 1⟩, ⟨"§ 120", "A20240028029", "159", 2⟩, ⟨"§ 120", "A20240028029", "159", 3⟩, ⟨"§ 121, stk. 1", "A20240028029", "155", 0⟩, ⟨"§ 121, stk. 1", "A20240028029", "159", 2⟩, ⟨"§ 121, stk. 1", "A20240028029", "159", 3⟩, ⟨"§ 121, stk. 2", "A20240028029", "155", 0⟩, ⟨"§ 128, stk. 1", "A20240028029", "167", 2⟩, ⟨"§ 130, stk. 4", "A20240028029", "175", 0⟩, ⟨"§ 135, stk. 1", "A20240028029", "42", 2⟩, ⟨"§ 135, stk. 1", "A20240028029", "42", 3⟩, ⟨"§ 145, stk. 1", "A20240028029", "8", 0⟩, ⟨"§ 148", "A20240028029", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "21", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "26", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "47", 1⟩, ⟨"Indledning (hjemmel)", "A20240028029", "47", 2⟩, ⟨"Indledning (hjemmel)", "A20240028029", "47", 6⟩, ⟨"Indledning (hjemmel)", "A20240028029", "56", 2⟩, ⟨"Indledning (hjemmel)", "A20240028029", "56", 3⟩, ⟨"Indledning (hjemmel)", "A20240028029", "56", 4⟩, ⟨"Indledning (hjemmel)", "A20240028029", "65", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "89", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "99", 1⟩, ⟨"Indledning (hjemmel)", "A20240028029", "103", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "153", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "160", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "171", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "177", 1⟩, ⟨"Indledning (hjemmel)", "A20240028029", "182", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "187", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "188", 1⟩, ⟨"Indledning (hjemmel)", "A20240028029", "190", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "191", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 39", "A20260020629", "6", 1⟩, ⟨"§ 39", "A20260020629", "6", 2⟩, ⟨"§ 39", "A20260020629", "7", 0⟩, ⟨"§ 39", "A20260020629", "9", 0⟩, ⟨"§ 39", "A20260020629", "13", 0⟩, ⟨"§ 39", "A20260020629", "14", 1⟩, ⟨"§ 39", "A20260020629", "14", 2⟩, ⟨"§ 39", "A20260020629", "14 a", 0⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 65, stk. 2", "A20260045329", "23 b", 0⟩, ⟨"§ 83, stk. 2", "A20260045329", "23 b", 0⟩, ⟨"§ 102, stk. 2", "A20260045329", "23 b", 0⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 103, stk. 3", "A20260064129", "83", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 142, stk. 3", "A20260066729", "15", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 18, stk. 2", "A20260068029", "9", 0⟩, ⟨"§ 22, stk. 2", "A20260068029", "9", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 29", "A20260079329", "13", 7⟩, ⟨"§ 70, stk. 5", "A20260079329", "22", 0⟩, ⟨"§ 70, stk. 5", "A20260079329", "25", 0⟩, ⟨"§ 70, stk. 5", "A20260079329", "34", 0⟩, ⟨"§ 70, stk. 5", "A20260079329", "68", 0⟩, ⟨"§ 70, stk. 5", "A20260079329", "69 j", 0⟩, ⟨"§ 71, stk. 7", "A20260079329", "22", 0⟩, ⟨"§ 71, stk. 7", "A20260079329", "25", 0⟩, ⟨"§ 71, stk. 7", "A20260079329", "34", 0⟩, ⟨"§ 71, stk. 7", "A20260079329", "68", 0⟩, ⟨"§ 71, stk. 7", "A20260079329", "69 j", 0⟩, ⟨"Indledning (hjemmel)", "A20260079329", "13", 16⟩, ⟨"Indledning (hjemmel)", "A20260079329", "13 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260079329", "13 f", 17⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 70, stk. 5", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 70, stk. 5", "A20260079329 § 25", "repealed_para"⟩, ⟨"§ 70, stk. 5", "A20260079329 § 34", "repealed_para"⟩, ⟨"§ 70, stk. 5", "A20260079329 § 68", "missing_para"⟩, ⟨"§ 71, stk. 7", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 71, stk. 7", "A20260079329 § 25", "repealed_para"⟩, ⟨"§ 71, stk. 7", "A20260079329 § 34", "repealed_para"⟩, ⟨"§ 71, stk. 7", "A20260079329 § 68", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20260079329 § 13, stk. 16", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260079329 § 13 f", "repealed_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20260080829", "55", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20260004605_0 : List ExtParaRef := [⟨"§ 11", "B20260004605", "9", 0⟩, ⟨"§ 57, stk. 1", "B20260004605", "8", 1⟩, ⟨"§ 154", "B20260004605", "42", 2⟩]
def expectedExtFaults_B20260004605_0 : List ParaFault := []
theorem ext_verified_B20260004605_0 : checkExtParaRefsTo DkLaw.D.B20260004605.law extRefs_B20260004605_0 = expectedExtFaults_B20260004605_0 := by decide +kernel

def extRefs_B20260056405_0 : List ExtParaRef := [⟨"§ 142, stk. 1", "B20260056405", "9", 0⟩]
def expectedExtFaults_B20260056405_0 : List ParaFault := []
theorem ext_verified_B20260056405_0 : checkExtParaRefsTo DkLaw.D.B20260056405.law extRefs_B20260056405_0 = expectedExtFaults_B20260056405_0 := by decide +kernel

end DkLaw.C.B20230121605
