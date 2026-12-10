import DkLaw.Basic
import DkLaw.D.A20240123029
import DkLaw.D.A20260084229
import DkLaw.D.B20240102705
import DkLaw.D.B20260081005

namespace DkLaw.C.B20110071905
open DkLaw

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"§ 7, stk. 5", "A20240123029", "10", 0⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := []
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 3", "A20260084229", "37 b", 4⟩, ⟨"§ 5, stk. 1", "A20260084229", "33", 1⟩, ⟨"§ 5, stk. 6", "A20260084229", "50", 1⟩, ⟨"§ 11, stk. 1", "A20260084229", "69", 0⟩, ⟨"§ 11, stk. 1", "A20260084229", "70", 0⟩, ⟨"§ 14, stk. 5", "A20260084229", "41", 1⟩, ⟨"§ 26, stk. 1", "A20260084229", "41", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "37 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "37 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "37 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "39 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "41 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "90", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "90", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 4⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20240102705_0 : List ExtParaRef := [⟨"§ 4", "B20240102705", "8", 0⟩]
def expectedExtFaults_B20240102705_0 : List ParaFault := []
theorem ext_verified_B20240102705_0 : checkExtParaRefsTo DkLaw.D.B20240102705.law extRefs_B20240102705_0 = expectedExtFaults_B20240102705_0 := by decide +kernel

def extRefs_B20260081005_0 : List ExtParaRef := [⟨"§ 21, stk. 1", "B20260081005", "49", 0⟩, ⟨"§ 21, stk. 1", "B20260081005", "50", 0⟩]
def expectedExtFaults_B20260081005_0 : List ParaFault := []
theorem ext_verified_B20260081005_0 : checkExtParaRefsTo DkLaw.D.B20260081005.law extRefs_B20260081005_0 = expectedExtFaults_B20260081005_0 := by decide +kernel

end DkLaw.C.B20110071905
