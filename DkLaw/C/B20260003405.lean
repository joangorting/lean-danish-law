import DkLaw.Basic
import DkLaw.D.A20250105429
import DkLaw.D.A20250122129
import DkLaw.D.A20260080829
import DkLaw.D.B20260004605

namespace DkLaw.C.B20260003405
open DkLaw

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250105429", "3", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250122129", "35", 4⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 4", "A20260080829", "44", 0⟩, ⟨"§ 18", "A20260080829", "53", 0⟩, ⟨"§ 18", "A20260080829", "56", 0⟩, ⟨"§ 28, stk. 2", "A20260080829", "74 a", 1⟩, ⟨"§ 29", "A20260080829", "75", 0⟩, ⟨"§ 30, stk. 3", "A20260080829", "78", 3⟩, ⟨"Indledning (hjemmel)", "A20260080829", "65", 6⟩, ⟨"Indledning (hjemmel)", "A20260080829", "65", 7⟩, ⟨"Indledning (hjemmel)", "A20260080829", "91", 11⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20260004605_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "B20260004605", "9", 0⟩, ⟨"§ 8, stk. 2", "B20260004605", "14", 0⟩]
def expectedExtFaults_B20260004605_0 : List ParaFault := []
theorem ext_verified_B20260004605_0 : checkExtParaRefsTo DkLaw.D.B20260004605.law extRefs_B20260004605_0 = expectedExtFaults_B20260004605_0 := by decide +kernel

end DkLaw.C.B20260003405
