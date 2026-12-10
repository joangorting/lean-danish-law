import DkLaw.Basic
import DkLaw.D.A20240092729
import DkLaw.D.A20240114929
import DkLaw.D.A20260084229

namespace DkLaw.C.B20180140105
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 3", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 3", "A20240114929", "11 a", 1⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 9", "A20260084229", "21 c", 3⟩, ⟨"§ 10", "A20260084229", "21 c", 1⟩, ⟨"§ 13, stk. 1", "A20260084229", "21 c", 2⟩, ⟨"§ 21, stk. 1", "A20260084229", "21 c", 5⟩, ⟨"§ 21, stk. 1", "A20260084229", "21 c", 1⟩, ⟨"§ 21, stk. 1", "A20260084229", "21 c", 2⟩, ⟨"§ 21, stk. 1", "A20260084229", "21 c", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "21 c", 6⟩, ⟨"Indledning (hjemmel)", "A20260084229", "21 c", 7⟩, ⟨"Indledning (hjemmel)", "A20260084229", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20180140105
