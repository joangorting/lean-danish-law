import DkLaw.Basic
import DkLaw.D.A20140033029
import DkLaw.D.A20160115629
import DkLaw.D.A20230042429

namespace DkLaw.C.B20250181405
open DkLaw

def extRefs_A20140033029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140033029", "1", 5⟩, ⟨"Indledning (hjemmel)", "A20140033029", "19", 4⟩]
def expectedExtFaults_A20140033029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20140033029 § 1, stk. 5", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20140033029 § 19, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20140033029_0 : checkExtParaRefsTo DkLaw.D.A20140033029.law extRefs_A20140033029_0 = expectedExtFaults_A20140033029_0 := by decide +kernel

def extRefs_A20160115629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160115629", "8 a", 2⟩, ⟨"Indledning (hjemmel)", "A20160115629", "27", 2⟩]
def expectedExtFaults_A20160115629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20160115629 § 8 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20160115629 § 27, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20160115629_0 : checkExtParaRefsTo DkLaw.D.A20160115629.law extRefs_A20160115629_0 = expectedExtFaults_A20160115629_0 := by decide +kernel

def extRefs_A20230042429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230042429", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20230042429", "21", 1⟩]
def expectedExtFaults_A20230042429_0 : List ParaFault := []
theorem ext_verified_A20230042429_0 : checkExtParaRefsTo DkLaw.D.A20230042429.law extRefs_A20230042429_0 = expectedExtFaults_A20230042429_0 := by decide +kernel

end DkLaw.C.B20250181405
