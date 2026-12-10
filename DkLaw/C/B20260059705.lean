import DkLaw.Basic
import DkLaw.D.A20260044229
import DkLaw.D.B19920110805
import DkLaw.D.B20260060705

namespace DkLaw.C.B20260059705
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 7", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "43", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "57", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "63", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "63", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "63", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_B19920110805_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "B19920110805", "1", 0⟩, ⟨"§ 4, stk. 3", "B19920110805", "4", 0⟩, ⟨"§ 4, stk. 3", "B19920110805", "6", 0⟩]
def expectedExtFaults_B19920110805_0 : List ParaFault := []
theorem ext_verified_B19920110805_0 : checkExtParaRefsTo DkLaw.D.B19920110805.law extRefs_B19920110805_0 = expectedExtFaults_B19920110805_0 := by decide +kernel

def extRefs_B20260060705_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "B20260060705", "35", 0⟩]
def expectedExtFaults_B20260060705_0 : List ParaFault := []
theorem ext_verified_B20260060705_0 : checkExtParaRefsTo DkLaw.D.B20260060705.law extRefs_B20260060705_0 = expectedExtFaults_B20260060705_0 := by decide +kernel

end DkLaw.C.B20260059705
