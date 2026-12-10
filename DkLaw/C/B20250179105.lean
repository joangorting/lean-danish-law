import DkLaw.Basic
import DkLaw.D.A20130068029
import DkLaw.D.A20170038030

namespace DkLaw.C.B20250179105
open DkLaw

def extRefs_A20130068029_0 : List ExtParaRef := [⟨"§ 3", "A20130068029", "5", 1⟩, ⟨"§ 3", "A20130068029", "5", 2⟩, ⟨"§ 3", "A20130068029", "5", 3⟩, ⟨"§ 3", "A20130068029", "5", 4⟩, ⟨"§ 3", "A20130068029", "6", 1⟩, ⟨"§ 3", "A20130068029", "6", 2⟩, ⟨"§ 3", "A20130068029", "7", 1⟩, ⟨"§ 3", "A20130068029", "7", 3⟩, ⟨"§ 3", "A20130068029", "7", 2⟩, ⟨"§ 3", "A20130068029", "7 a", 0⟩, ⟨"§ 3", "A20130068029", "8", 3⟩, ⟨"§ 3", "A20130068029", "9", 1⟩, ⟨"§ 3", "A20130068029", "10", 1⟩, ⟨"§ 3", "A20130068029", "10", 2⟩, ⟨"§ 3", "A20130068029", "10", 3⟩, ⟨"§ 3", "A20130068029", "11", 1⟩, ⟨"§ 3", "A20130068029", "11", 2⟩, ⟨"§ 3", "A20130068029", "11", 3⟩, ⟨"§ 3", "A20130068029", "14", 0⟩, ⟨"§ 3", "A20130068029", "15", 0⟩, ⟨"§ 4, stk. 2", "A20130068029", "16", 2⟩, ⟨"§ 4, stk. 2", "A20130068029", "16", 1⟩, ⟨"§ 4, stk. 2", "A20130068029", "23", 0⟩, ⟨"§ 4, stk. 2", "A20130068029", "47", 1⟩, ⟨"§ 6, stk. 2", "A20130068029", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20130068029", "14 a", 0⟩]
def expectedExtFaults_A20130068029_0 : List ParaFault := [⟨"§ 3", "A20130068029 § 7, stk. 3", "stk_out_of_range"⟩, ⟨"§ 3", "A20130068029 § 7 a", "missing_para"⟩, ⟨"§ 4, stk. 2", "A20130068029 § 16", "missing_para"⟩, ⟨"§ 4, stk. 2", "A20130068029 § 16", "missing_para"⟩, ⟨"§ 4, stk. 2", "A20130068029 § 23", "missing_para"⟩, ⟨"§ 4, stk. 2", "A20130068029 § 47", "missing_para"⟩]
theorem ext_verified_A20130068029_0 : checkExtParaRefsTo DkLaw.D.A20130068029.law extRefs_A20130068029_0 = expectedExtFaults_A20130068029_0 := by decide +kernel

def extRefs_A20170038030_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170038030", "18", 0⟩]
def expectedExtFaults_A20170038030_0 : List ParaFault := []
theorem ext_verified_A20170038030_0 : checkExtParaRefsTo DkLaw.D.A20170038030.law extRefs_A20170038030_0 = expectedExtFaults_A20170038030_0 := by decide +kernel

end DkLaw.C.B20250179105
