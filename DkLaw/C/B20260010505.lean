import DkLaw.Basic
import DkLaw.D.A20190121729
import DkLaw.D.A20250124329
import DkLaw.D.A20260084229

namespace DkLaw.C.B20260010505
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 10", "A20190121729", "24", 1⟩, ⟨"§ 10", "A20190121729", "31", 1⟩, ⟨"§ 10", "A20190121729", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20190121729", "24", 4⟩, ⟨"Indledning (hjemmel)", "A20190121729", "31", 3⟩, ⟨"Indledning (hjemmel)", "A20190121729", "35", 4⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20250124329_0 : List ExtParaRef := [⟨"§ 1", "A20250124329", "1", 4⟩, ⟨"§ 13, stk. 2", "A20250124329", "3 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250124329", "1", 10⟩]
def expectedExtFaults_A20250124329_0 : List ParaFault := []
theorem ext_verified_A20250124329_0 : checkExtParaRefsTo DkLaw.D.A20250124329.law extRefs_A20250124329_0 = expectedExtFaults_A20250124329_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260084229", "32 b", 3⟩, ⟨"§ 3, stk. 2", "A20260084229", "32 b", 3⟩, ⟨"§ 4, stk. 1", "A20260084229", "32 b", 2⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20260010505
