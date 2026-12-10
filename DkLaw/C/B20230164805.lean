import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20260089629

namespace DkLaw.C.B20230164805
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1", "A20230033929", "75 a", 1⟩, ⟨"§ 2", "A20230033929", "75 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "75 a", 4⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := [⟨"§ 1", "A20230033929 § 75 a", "missing_para"⟩, ⟨"§ 2", "A20230033929 § 75 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20230033929 § 75 a", "missing_para"⟩]
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260089629", "78", 3⟩, ⟨"§ 6, stk. 2", "A20260089629", "78", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20230164805
