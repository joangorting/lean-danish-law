import DkLaw.Basic
import DkLaw.D.A20260097029

namespace DkLaw.C.B20210071205
open DkLaw

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097029", "39 b", 0⟩, ⟨"§ 5, stk. 4", "A20260097029", "49", 0⟩, ⟨"§ 5, stk. 5", "A20260097029", "29", 1⟩, ⟨"§ 6, stk. 1", "A20260097029", "30", 0⟩, ⟨"§ 6, stk. 1", "A20260097029", "32 b", 0⟩, ⟨"§ 6, stk. 2", "A20260097029", "30", 0⟩, ⟨"§ 6, stk. 2", "A20260097029", "32 b", 0⟩, ⟨"§ 7, stk. 1", "A20260097029", "30", 0⟩, ⟨"§ 7, stk. 1", "A20260097029", "32 b", 0⟩, ⟨"§ 7, stk. 3", "A20260097029", "30", 0⟩, ⟨"§ 7, stk. 3", "A20260097029", "32 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260097029", "30", 8⟩, ⟨"Indledning (hjemmel)", "A20260097029", "32 b", 8⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := [⟨"§ 6, stk. 1", "A20260097029 § 30", "repealed_para"⟩, ⟨"§ 6, stk. 1", "A20260097029 § 32 b", "repealed_para"⟩, ⟨"§ 6, stk. 2", "A20260097029 § 30", "repealed_para"⟩, ⟨"§ 6, stk. 2", "A20260097029 § 32 b", "repealed_para"⟩, ⟨"§ 7, stk. 1", "A20260097029 § 30", "repealed_para"⟩, ⟨"§ 7, stk. 1", "A20260097029 § 32 b", "repealed_para"⟩, ⟨"§ 7, stk. 3", "A20260097029 § 30", "repealed_para"⟩, ⟨"§ 7, stk. 3", "A20260097029 § 32 b", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20260097029 § 30", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20260097029 § 32 b", "repealed_para"⟩]
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20210071205
