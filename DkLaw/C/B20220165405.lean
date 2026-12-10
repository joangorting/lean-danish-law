import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20260084229

namespace DkLaw.C.B20220165405
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140043329", "1", 3⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260084229", "33", 0⟩, ⟨"§ 8, stk. 2", "A20260084229", "33", 0⟩, ⟨"§ 9, stk. 2", "A20260084229", "33", 0⟩, ⟨"§ 16, stk. 2", "A20260084229", "33", 0⟩, ⟨"§ 18, stk. 1", "A20260084229", "33", 0⟩, ⟨"§ 31, stk. 1", "A20260084229", "29", 0⟩, ⟨"§ 31, stk. 1", "A20260084229", "9 q", 1⟩, ⟨"§ 31, stk. 1", "A20260084229", "37", 0⟩, ⟨"§ 48", "A20260084229", "9 y", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20220165405
