import DkLaw.Basic
import DkLaw.D.A20230069229
import DkLaw.D.B20230079505

namespace DkLaw.C.B20160083305
open DkLaw

def extRefs_A20230069229_0 : List ExtParaRef := [⟨"§ 2", "A20230069229", "22", 0⟩, ⟨"§ 8, stk. 1", "A20230069229", "15", 0⟩, ⟨"§ 12", "A20230069229", "8", 0⟩, ⟨"§ 12", "A20230069229", "13", 0⟩]
def expectedExtFaults_A20230069229_0 : List ParaFault := [⟨"§ 2", "A20230069229 § 22", "missing_para"⟩, ⟨"§ 8, stk. 1", "A20230069229 § 15", "missing_para"⟩, ⟨"§ 12", "A20230069229 § 8", "missing_para"⟩, ⟨"§ 12", "A20230069229 § 13", "missing_para"⟩]
theorem ext_verified_A20230069229_0 : checkExtParaRefsTo DkLaw.D.A20230069229.law extRefs_A20230069229_0 = expectedExtFaults_A20230069229_0 := by decide +kernel

def extRefs_B20230079505_0 : List ExtParaRef := [⟨"§ 3, stk. 7", "B20230079505", "2", 2⟩]
def expectedExtFaults_B20230079505_0 : List ParaFault := []
theorem ext_verified_B20230079505_0 : checkExtParaRefsTo DkLaw.D.B20230079505.law extRefs_B20230079505_0 = expectedExtFaults_B20230079505_0 := by decide +kernel

end DkLaw.C.B20160083305
