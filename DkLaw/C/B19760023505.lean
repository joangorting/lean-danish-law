import DkLaw.Basic
import DkLaw.D.A19240009130

namespace DkLaw.C.B19760023505
open DkLaw

def extRefs_A19240009130_0 : List ExtParaRef := [⟨"§ 10", "A19240009130", "35", 0⟩]
def expectedExtFaults_A19240009130_0 : List ParaFault := [⟨"§ 10", "A19240009130 § 35", "missing_para"⟩]
theorem ext_verified_A19240009130_0 : checkExtParaRefsTo DkLaw.D.A19240009130.law extRefs_A19240009130_0 = expectedExtFaults_A19240009130_0 := by decide +kernel

end DkLaw.C.B19760023505
