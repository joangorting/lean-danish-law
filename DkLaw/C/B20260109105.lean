import DkLaw.Basic
import DkLaw.D.A20160115629
import DkLaw.D.A20250101729

namespace DkLaw.C.B20260109105
open DkLaw

def extRefs_A20160115629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20160115629", "21", 2⟩]
def expectedExtFaults_A20160115629_0 : List ParaFault := []
theorem ext_verified_A20160115629_0 : checkExtParaRefsTo DkLaw.D.A20160115629.law extRefs_A20160115629_0 = expectedExtFaults_A20160115629_0 := by decide +kernel

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 2", "A20250101729", "29 l", 1⟩, ⟨"§ 4, stk. 2", "A20250101729", "23 a", 3⟩, ⟨"§ 4, stk. 2", "A20250101729", "26", 5⟩, ⟨"§ 4, stk. 2", "A20250101729", "27", 10⟩, ⟨"§ 5", "A20250101729", "27", 7⟩, ⟨"§ 5", "A20250101729", "29", 3⟩, ⟨"Indledning (hjemmel)", "A20250101729", "29 t", 3⟩, ⟨"Indledning (hjemmel)", "A20250101729", "38", 0⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

end DkLaw.C.B20260109105
