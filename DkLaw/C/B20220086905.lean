import DkLaw.Basic
import DkLaw.D.A20220034130
import DkLaw.D.A20220118429
import DkLaw.D.A20240057229

namespace DkLaw.C.B20220086905
open DkLaw

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 5, stk. 5", "A20220034130", "11", 2⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20220118429_0 : List ExtParaRef := [⟨"§ 5, stk. 5", "A20220118429", "4", 4⟩, ⟨"§ 6", "A20220118429", "4", 2⟩, ⟨"§ 6", "A20220118429", "4", 4⟩, ⟨"§ 6", "A20220118429", "4", 5⟩, ⟨"§ 6", "A20220118429", "4", 6⟩, ⟨"§ 12, stk. 1", "A20220118429", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20220118429", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20220118429", "2", 6⟩, ⟨"Indledning (hjemmel)", "A20220118429", "2", 8⟩, ⟨"Indledning (hjemmel)", "A20220118429", "4", 8⟩, ⟨"Indledning (hjemmel)", "A20220118429", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20220118429", "8", 6⟩]
def expectedExtFaults_A20220118429_0 : List ParaFault := []
theorem ext_verified_A20220118429_0 : checkExtParaRefsTo DkLaw.D.A20220118429.law extRefs_A20220118429_0 = expectedExtFaults_A20220118429_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20240057229", "40", 0⟩, ⟨"§ 5, stk. 2", "A20240057229", "41", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.B20220086905
