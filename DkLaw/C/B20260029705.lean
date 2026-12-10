import DkLaw.Basic
import DkLaw.D.A20190076629
import DkLaw.D.A20260066229

namespace DkLaw.C.B20260029705
open DkLaw

def extRefs_A20190076629_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20190076629", "11 a", 1⟩, ⟨"§ 2", "A20190076629", "40", 1⟩, ⟨"§ 2", "A20190076629", "11 a", 0⟩]
def expectedExtFaults_A20190076629_0 : List ParaFault := [⟨"§ 1, stk. 3", "A20190076629 § 11 a", "missing_para"⟩, ⟨"§ 2", "A20190076629 § 11 a", "missing_para"⟩]
theorem ext_verified_A20190076629_0 : checkExtParaRefsTo DkLaw.D.A20190076629.law extRefs_A20190076629_0 = expectedExtFaults_A20190076629_0 := by decide +kernel

def extRefs_A20260066229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260066229", "44 b", 0⟩, ⟨"§ 2", "A20260066229", "44 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260066229", "42", 0⟩]
def expectedExtFaults_A20260066229_0 : List ParaFault := []
theorem ext_verified_A20260066229_0 : checkExtParaRefsTo DkLaw.D.A20260066229.law extRefs_A20260066229_0 = expectedExtFaults_A20260066229_0 := by decide +kernel

end DkLaw.C.B20260029705
