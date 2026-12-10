import DkLaw.Basic
import DkLaw.D.A20240025429
import DkLaw.D.A20240028029
import DkLaw.D.A20240102129
import DkLaw.D.A20260080829
import DkLaw.D.B20250087605

namespace DkLaw.C.B20260004605
open DkLaw

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240025429", "17 a", 0⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := []
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 13", "A20240028029", "22", 3⟩, ⟨"§ 13", "A20240028029", "23", 1⟩, ⟨"§ 23", "A20240028029", "97 a", 0⟩, ⟨"§ 23", "A20240028029", "96", 0⟩, ⟨"§ 24, stk. 1", "A20240028029", "97 b", 0⟩, ⟨"§ 24, stk. 2", "A20240028029", "97 b", 0⟩, ⟨"§ 24, stk. 3", "A20240028029", "97 b", 0⟩, ⟨"§ 25", "A20240028029", "50", 2⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20240102129_0 : List ExtParaRef := [⟨"§ 28, stk. 1", "A20240102129", "6", 0⟩, ⟨"§ 28, stk. 3", "A20240102129", "6", 0⟩]
def expectedExtFaults_A20240102129_0 : List ParaFault := []
theorem ext_verified_A20240102129_0 : checkExtParaRefsTo DkLaw.D.A20240102129.law extRefs_A20240102129_0 = expectedExtFaults_A20240102129_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 21, stk. 1", "A20260080829", "62", 3⟩, ⟨"§ 28, stk. 1", "A20260080829", "62", 1⟩, ⟨"§ 44, stk. 7", "A20260080829", "53", 2⟩, ⟨"Indledning (hjemmel)", "A20260080829", "52 f", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "57", 5⟩, ⟨"Indledning (hjemmel)", "A20260080829", "62", 10⟩, ⟨"Indledning (hjemmel)", "A20260080829", "62 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "62 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260080829", "63 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260080829", "65", 6⟩, ⟨"Indledning (hjemmel)", "A20260080829", "65 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260080829", "88", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "100 c", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20250087605_0 : List ExtParaRef := [⟨"§ 44, stk. 8", "B20250087605", "14", 0⟩, ⟨"§ 44, stk. 9", "B20250087605", "14", 0⟩, ⟨"§ 44, stk. 9", "B20250087605", "15", 0⟩, ⟨"§ 44, stk. 9", "B20250087605", "26", 0⟩, ⟨"§ 44, stk. 9", "B20250087605", "30", 0⟩]
def expectedExtFaults_B20250087605_0 : List ParaFault := []
theorem ext_verified_B20250087605_0 : checkExtParaRefsTo DkLaw.D.B20250087605.law extRefs_B20250087605_0 = expectedExtFaults_B20250087605_0 := by decide +kernel

end DkLaw.C.B20260004605
