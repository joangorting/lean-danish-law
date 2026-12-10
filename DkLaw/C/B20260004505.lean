import DkLaw.Basic
import DkLaw.D.A20240025429
import DkLaw.D.A20240028029
import DkLaw.D.A20250129429
import DkLaw.D.A20260080829
import DkLaw.D.B20250087605
import DkLaw.D.B20260004605

namespace DkLaw.C.B20260004505
open DkLaw

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240025429", "17 a", 0⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := []
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 3", "A20240028029", "97 b", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 30, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 30, stk. 2", "A20250129429", "152 c", 0⟩, ⟨"§ 30, stk. 2", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 3", "A20260080829", "53", 1⟩, ⟨"§ 3", "A20260080829", "53", 8⟩, ⟨"§ 17, stk. 2", "A20260080829", "60", 1⟩, ⟨"§ 17, stk. 2", "A20260080829", "73", 2⟩, ⟨"§ 17, stk. 3", "A20260080829", "60", 1⟩, ⟨"§ 17, stk. 3", "A20260080829", "73", 2⟩, ⟨"§ 27, stk. 5", "A20260080829", "53", 3⟩, ⟨"§ 30, stk. 2", "A20260080829", "94 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260080829", "62", 10⟩, ⟨"Indledning (hjemmel)", "A20260080829", "63", 5⟩, ⟨"Indledning (hjemmel)", "A20260080829", "65", 6⟩, ⟨"Indledning (hjemmel)", "A20260080829", "65 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260080829", "94 a", 1⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20250087605_0 : List ExtParaRef := [⟨"§ 27, stk. 6", "B20250087605", "14", 0⟩, ⟨"§ 27, stk. 7", "B20250087605", "14", 0⟩, ⟨"§ 27, stk. 7", "B20250087605", "15", 0⟩, ⟨"§ 27, stk. 7", "B20250087605", "26", 0⟩, ⟨"§ 27, stk. 7", "B20250087605", "30", 0⟩]
def expectedExtFaults_B20250087605_0 : List ParaFault := []
theorem ext_verified_B20250087605_0 : checkExtParaRefsTo DkLaw.D.B20250087605.law extRefs_B20250087605_0 = expectedExtFaults_B20250087605_0 := by decide +kernel

def extRefs_B20260004605_0 : List ExtParaRef := [⟨"§ 3", "B20260004605", "43", 0⟩, ⟨"§ 3", "B20260004605", "16", 0⟩, ⟨"§ 3", "B20260004605", "32", 0⟩, ⟨"§ 14, stk. 1", "B20260004605", "9", 0⟩, ⟨"§ 14, stk. 3", "B20260004605", "9", 0⟩, ⟨"§ 14, stk. 4", "B20260004605", "9", 0⟩, ⟨"§ 24, stk. 4", "B20260004605", "43", 0⟩]
def expectedExtFaults_B20260004605_0 : List ParaFault := []
theorem ext_verified_B20260004605_0 : checkExtParaRefsTo DkLaw.D.B20260004605.law extRefs_B20260004605_0 = expectedExtFaults_B20260004605_0 := by decide +kernel

end DkLaw.C.B20260004505
