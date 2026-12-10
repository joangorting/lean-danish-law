import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20230000429

namespace DkLaw.C.B20260005005
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 21", "A20160171530", "6", 1⟩, ⟨"§ 21", "A20160171530", "3", 1⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20230000429_0 : List ExtParaRef := [⟨"§ 4", "A20230000429", "30 a", 2⟩, ⟨"§ 24", "A20230000429", "50", 1⟩, ⟨"§ 24", "A20230000429", "52", 0⟩]
def expectedExtFaults_A20230000429_0 : List ParaFault := [⟨"§ 4", "A20230000429 § 30 a", "missing_para"⟩]
theorem ext_verified_A20230000429_0 : checkExtParaRefsTo DkLaw.D.A20230000429.law extRefs_A20230000429_0 = expectedExtFaults_A20230000429_0 := by decide +kernel

end DkLaw.C.B20260005005
