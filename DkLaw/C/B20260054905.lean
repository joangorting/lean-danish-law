import DkLaw.Basic
import DkLaw.D.A20170100229
import DkLaw.D.A20240015229
import DkLaw.D.A20240033529
import DkLaw.D.A20240124329
import DkLaw.D.A20260080829
import DkLaw.D.B20250087605

namespace DkLaw.C.B20260054905
open DkLaw

def extRefs_A20170100229_0 : List ExtParaRef := [⟨"§ 26", "A20170100229", "8", 0⟩, ⟨"§ 26", "A20170100229", "2 b", 0⟩, ⟨"§ 26", "A20170100229", "2 a", 0⟩]
def expectedExtFaults_A20170100229_0 : List ParaFault := []
theorem ext_verified_A20170100229_0 : checkExtParaRefsTo DkLaw.D.A20170100229.law extRefs_A20170100229_0 = expectedExtFaults_A20170100229_0 := by decide +kernel

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 20, stk. 3", "A20240015229", "7", 0⟩, ⟨"§ 20, stk. 3", "A20240015229", "7", 1⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"§ 26", "A20240033529", "42", 0⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 3, stk. 5", "A20240124329", "10 a", 0⟩, ⟨"§ 3, stk. 5", "A20240124329", "12 a", 0⟩, ⟨"§ 3, stk. 5", "A20240124329", "29 a", 0⟩, ⟨"§ 3, stk. 7", "A20240124329", "10 a", 0⟩, ⟨"§ 3, stk. 7", "A20240124329", "12 a", 0⟩, ⟨"§ 3, stk. 7", "A20240124329", "29 a", 0⟩, ⟨"§ 4, stk. 3", "A20240124329", "10 a", 0⟩, ⟨"§ 4, stk. 3", "A20240124329", "12 a", 0⟩, ⟨"§ 4, stk. 3", "A20240124329", "29 a", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1", "A20260080829", "74", 0⟩, ⟨"§ 2, stk. 1", "A20260080829", "74 j", 8⟩, ⟨"§ 2, stk. 3", "A20260080829", "74 j", 8⟩, ⟨"§ 2, stk. 3", "A20260080829", "74 k", 0⟩, ⟨"§ 3, stk. 1", "A20260080829", "74", 0⟩, ⟨"§ 3, stk. 5", "A20260080829", "74 j", 5⟩, ⟨"§ 4, stk. 3", "A20260080829", "74 j", 5⟩, ⟨"§ 5, stk. 1", "A20260080829", "74 j", 8⟩, ⟨"§ 5, stk. 3", "A20260080829", "74 j", 8⟩, ⟨"§ 5, stk. 3", "A20260080829", "74 j", 9⟩, ⟨"§ 7, stk. 1", "A20260080829", "74 j", 6⟩, ⟨"§ 7, stk. 1", "A20260080829", "74 j", 8⟩, ⟨"§ 7, stk. 2", "A20260080829", "74 k", 0⟩, ⟨"§ 7, stk. 2", "A20260080829", "74 j", 6⟩, ⟨"§ 7, stk. 3", "A20260080829", "74 j", 7⟩, ⟨"§ 16, stk. 1", "A20260080829", "52", 0⟩, ⟨"§ 16, stk. 1", "A20260080829", "47", 0⟩, ⟨"§ 16, stk. 1", "A20260080829", "70", 0⟩, ⟨"§ 16, stk. 9", "A20260080829", "47", 0⟩, ⟨"§ 16, stk. 9", "A20260080829", "70", 0⟩, ⟨"§ 24", "A20260080829", "61", 2⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 i", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 j", 10⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 k", 3⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 n", 17⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20250087605_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "B20250087605", "3", 5⟩, ⟨"§ 16, stk. 8", "B20250087605", "3", 5⟩]
def expectedExtFaults_B20250087605_0 : List ParaFault := []
theorem ext_verified_B20250087605_0 : checkExtParaRefsTo DkLaw.D.B20250087605.law extRefs_B20250087605_0 = expectedExtFaults_B20250087605_0 := by decide +kernel

end DkLaw.C.B20260054905
