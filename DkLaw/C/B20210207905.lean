import DkLaw.Basic
import DkLaw.D.A20260084229
import DkLaw.D.B20240102705

namespace DkLaw.C.B20210207905
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260084229", "33", 0⟩, ⟨"§ 3, stk. 3", "A20260084229", "41", 0⟩, ⟨"§ 3, stk. 4", "A20260084229", "33", 0⟩, ⟨"§ 3, stk. 4", "A20260084229", "41", 0⟩, ⟨"§ 3, stk. 5", "A20260084229", "33", 0⟩, ⟨"§ 3, stk. 5", "A20260084229", "41", 0⟩, ⟨"§ 3, stk. 6", "A20260084229", "33", 0⟩, ⟨"§ 3, stk. 6", "A20260084229", "41", 0⟩, ⟨"§ 3, stk. 7", "A20260084229", "33", 0⟩, ⟨"§ 3, stk. 7", "A20260084229", "41", 0⟩, ⟨"§ 3, stk. 8", "A20260084229", "33", 0⟩, ⟨"§ 3, stk. 8", "A20260084229", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35", 2⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20240102705_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "B20240102705", "36", 0⟩]
def expectedExtFaults_B20240102705_0 : List ParaFault := []
theorem ext_verified_B20240102705_0 : checkExtParaRefsTo DkLaw.D.B20240102705.law extRefs_B20240102705_0 = expectedExtFaults_B20240102705_0 := by decide +kernel

end DkLaw.C.B20210207905
