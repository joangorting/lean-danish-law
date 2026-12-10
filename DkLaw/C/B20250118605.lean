import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20230070329
import DkLaw.D.A20240006229
import DkLaw.D.A20240006429

namespace DkLaw.C.B20250118605
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 38, stk. 2", "A20230033929", "39", 0⟩, ⟨"§ 38, stk. 2", "A20230033929", "40", 0⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230070329", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20230070329", "72", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "50", 0⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20240006429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006429", "11", 3⟩, ⟨"Indledning (hjemmel)", "A20240006429", "11 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240006429", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20240006429", "12", 4⟩, ⟨"Indledning (hjemmel)", "A20240006429", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20240006429", "14", 4⟩, ⟨"Indledning (hjemmel)", "A20240006429", "14", 5⟩, ⟨"Indledning (hjemmel)", "A20240006429", "14", 6⟩, ⟨"Indledning (hjemmel)", "A20240006429", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20240006429", "17", 1⟩, ⟨"Indledning (hjemmel)", "A20240006429", "35", 0⟩, ⟨"Indledning (hjemmel)", "A20240006429", "37 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240006429", "37 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240006429", "38", 4⟩]
def expectedExtFaults_A20240006429_0 : List ParaFault := []
theorem ext_verified_A20240006429_0 : checkExtParaRefsTo DkLaw.D.A20240006429.law extRefs_A20240006429_0 = expectedExtFaults_A20240006429_0 := by decide +kernel

end DkLaw.C.B20250118605
