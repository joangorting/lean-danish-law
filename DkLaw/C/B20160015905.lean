import DkLaw.Basic
import DkLaw.D.A20190121729
import DkLaw.D.A20240043529
import DkLaw.D.A20240105029
import DkLaw.D.A20250124329
import DkLaw.D.B20260010405

namespace DkLaw.C.B20160015905
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 5", "A20190121729", "24", 1⟩, ⟨"§ 5", "A20190121729", "31", 1⟩, ⟨"§ 5", "A20190121729", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20190121729", "24", 4⟩, ⟨"Indledning (hjemmel)", "A20190121729", "31", 3⟩, ⟨"Indledning (hjemmel)", "A20190121729", "35", 4⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240043529", "3", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240105029", "2", 1⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

def extRefs_A20250124329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250124329", "1", 6⟩]
def expectedExtFaults_A20250124329_0 : List ParaFault := []
theorem ext_verified_A20250124329_0 : checkExtParaRefsTo DkLaw.D.A20250124329.law extRefs_A20250124329_0 = expectedExtFaults_A20250124329_0 := by decide +kernel

def extRefs_B20260010405_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "B20260010405", "15", 0⟩, ⟨"§ 6, stk. 1", "B20260010405", "11", 3⟩, ⟨"§ 12, stk. 2", "B20260010405", "15", 0⟩, ⟨"§ 12, stk. 2", "B20260010405", "11", 3⟩]
def expectedExtFaults_B20260010405_0 : List ParaFault := [⟨"§ 6, stk. 1", "B20260010405 § 11, stk. 3", "stk_out_of_range"⟩, ⟨"§ 12, stk. 2", "B20260010405 § 11, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_B20260010405_0 : checkExtParaRefsTo DkLaw.D.B20260010405.law extRefs_B20260010405_0 = expectedExtFaults_B20260010405_0 := by decide +kernel

end DkLaw.C.B20160015905
