import DkLaw.Basic
import DkLaw.D.A20240114929
import DkLaw.D.A20240123029
import DkLaw.D.A20260084229

namespace DkLaw.C.B20130126005
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 2", "A20240114929", "26", 0⟩, ⟨"§ 3", "A20240114929", "26", 2⟩, ⟨"§ 3", "A20240114929", "27", 0⟩, ⟨"§ 6, stk. 1", "A20240114929", "21", 2⟩, ⟨"§ 6, stk. 2", "A20240114929", "21", 2⟩, ⟨"§ 6, stk. 3", "A20240114929", "21", 2⟩, ⟨"§ 9, stk. 4", "A20240114929", "21", 0⟩, ⟨"§ 28", "A20240114929", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "56", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "69", 2⟩, ⟨"Indledning (hjemmel)", "A20240114929", "69 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "78", 5⟩, ⟨"Indledning (hjemmel)", "A20240114929", "84", 2⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240123029", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20240123029", "31", 4⟩, ⟨"Indledning (hjemmel)", "A20240123029", "44", 3⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := []
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260084229", "19", 1⟩, ⟨"§ 7, stk. 1", "A20260084229", "19", 1⟩, ⟨"§ 9, stk. 4", "A20260084229", "24", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20130126005
