import DkLaw.Basic
import DkLaw.D.A20240123029
import DkLaw.D.A20260084229
import DkLaw.D.B20260081005

namespace DkLaw.C.B20090025205
open DkLaw

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"§ 10, stk. 5", "A20240123029", "10", 0⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := []
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 3", "A20260084229", "37 b", 4⟩, ⟨"§ 4, stk. 10", "A20260084229", "41", 2⟩, ⟨"§ 8, stk. 1", "A20260084229", "33", 1⟩, ⟨"§ 8, stk. 6", "A20260084229", "50", 1⟩, ⟨"§ 15, stk. 1", "A20260084229", "69", 0⟩, ⟨"§ 15, stk. 1", "A20260084229", "70", 0⟩, ⟨"§ 18, stk. 5", "A20260084229", "41", 1⟩, ⟨"§ 30, stk. 1", "A20260084229", "41", 1⟩, ⟨"§ 34, stk. 1", "A20260084229", "71", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "37 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "37 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "37 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "39 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "41 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "74", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "90", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "90", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 4⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20260081005_0 : List ExtParaRef := [⟨"§ 3", "B20260081005", "3", 1⟩, ⟨"§ 25, stk. 1", "B20260081005", "53", 0⟩, ⟨"§ 25, stk. 1", "B20260081005", "54", 0⟩]
def expectedExtFaults_B20260081005_0 : List ParaFault := []
theorem ext_verified_B20260081005_0 : checkExtParaRefsTo DkLaw.D.B20260081005.law extRefs_B20260081005_0 = expectedExtFaults_B20260081005_0 := by decide +kernel

end DkLaw.C.B20090025205
