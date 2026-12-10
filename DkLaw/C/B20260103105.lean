import DkLaw.Basic
import DkLaw.D.A20260042729
import DkLaw.D.A20260043229
import DkLaw.D.A20260044529
import DkLaw.D.A20260046829
import DkLaw.D.B20250094305

namespace DkLaw.C.B20260103105
open DkLaw

def extRefs_A20260042729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260042729", "70", 3⟩, ⟨"Indledning (hjemmel)", "A20260042729", "117", 11⟩]
def expectedExtFaults_A20260042729_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260042729 § 117, stk. 11", "stk_out_of_range"⟩]
theorem ext_verified_A20260042729_0 : checkExtParaRefsTo DkLaw.D.A20260042729.law extRefs_A20260042729_0 = expectedExtFaults_A20260042729_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260043229", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "195", 4⟩, ⟨"Indledning (hjemmel)", "A20260043229", "195 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044529", "94", 3⟩, ⟨"Indledning (hjemmel)", "A20260044529", "190", 6⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260046829", "131", 6⟩, ⟨"Indledning (hjemmel)", "A20260046829", "190", 5⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

def extRefs_B20250094305_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "B20250094305", "173", 0⟩, ⟨"§ 2, stk. 1", "B20250094305", "174", 0⟩, ⟨"§ 2, stk. 1", "B20250094305", "152", 0⟩, ⟨"§ 2, stk. 1", "B20250094305", "153", 0⟩, ⟨"§ 3, stk. 3", "B20250094305", "149", 0⟩, ⟨"§ 4, stk. 4", "B20250094305", "173", 1⟩, ⟨"§ 4, stk. 4", "B20250094305", "174", 1⟩, ⟨"§ 4, stk. 4", "B20250094305", "173", 3⟩, ⟨"§ 4, stk. 4", "B20250094305", "174", 3⟩, ⟨"§ 4, stk. 4", "B20250094305", "156", 0⟩, ⟨"§ 16", "B20250094305", "179", 0⟩]
def expectedExtFaults_B20250094305_0 : List ParaFault := []
theorem ext_verified_B20250094305_0 : checkExtParaRefsTo DkLaw.D.B20250094305.law extRefs_B20250094305_0 = expectedExtFaults_B20250094305_0 := by decide +kernel

end DkLaw.C.B20260103105
