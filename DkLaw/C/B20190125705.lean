import DkLaw.Basic
import DkLaw.D.A20260084229
import DkLaw.D.A20260096429

namespace DkLaw.C.B20190125705
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20260084229", "33", 1⟩, ⟨"§ 22, stk. 1", "A20260084229", "19", 0⟩, ⟨"§ 22, stk. 2", "A20260084229", "33", 0⟩, ⟨"§ 22, stk. 3", "A20260084229", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "19", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "83", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "88", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"§ 54, stk. 2", "A20260096429", "48", 0⟩, ⟨"Indledning (hjemmel)", "A20260096429", "49", 9⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

end DkLaw.C.B20190125705
