import DkLaw.Basic
import DkLaw.D.A20260011829
import DkLaw.D.A20260084229

namespace DkLaw.C.B20080026605
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20260011829", "72", 0⟩, ⟨"§ 7, stk. 1", "A20260011829", "75", 0⟩, ⟨"§ 7, stk. 1", "A20260011829", "88 a", 1⟩, ⟨"§ 7, stk. 1", "A20260011829", "124 j", 0⟩, ⟨"§ 7, stk. 1", "A20260011829", "124 p", 0⟩, ⟨"§ 7, stk. 1", "A20260011829", "124 q", 0⟩, ⟨"§ 7, stk. 2", "A20260011829", "5", 0⟩, ⟨"§ 7, stk. 2", "A20260011829", "7", 0⟩, ⟨"§ 7, stk. 2", "A20260011829", "72", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := [⟨"§ 7, stk. 1", "A20260011829 § 72", "repealed_para"⟩, ⟨"§ 7, stk. 1", "A20260011829 § 75", "repealed_para"⟩, ⟨"§ 7, stk. 1", "A20260011829 § 124 j", "repealed_para"⟩, ⟨"§ 7, stk. 1", "A20260011829 § 124 p", "repealed_para"⟩, ⟨"§ 7, stk. 2", "A20260011829 § 72", "repealed_para"⟩]
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 4", "A20260084229", "50 b", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20080026605
