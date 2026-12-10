import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260045329
import DkLaw.D.A20260079329
import DkLaw.D.A20260080829

namespace DkLaw.C.B20250078405
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240028029", "143", 1⟩, ⟨"§ 1, stk. 1", "A20240028029", "90", 0⟩, ⟨"§ 1, stk. 1", "A20240028029", "95", 2⟩, ⟨"§ 1, stk. 1", "A20240028029", "95", 3⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260045329", "23 a", 6⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260079329", "12", 1⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260080829", "54", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20250078405
