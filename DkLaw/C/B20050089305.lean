import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20240092729
import DkLaw.D.B20230069505

namespace DkLaw.C.B20050089305
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 46, stk. 2", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 23", "A20240092729", "3", 1⟩, ⟨"§ 23", "A20240092729", "3", 2⟩, ⟨"§ 23", "A20240092729", "3", 3⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_B20230069505_0 : List ExtParaRef := [⟨"§ 23", "B20230069505", "2", 1⟩, ⟨"§ 23", "B20230069505", "2", 3⟩, ⟨"§ 32, stk. 5", "B20230069505", "2", 1⟩, ⟨"§ 32, stk. 5", "B20230069505", "34", 0⟩]
def expectedExtFaults_B20230069505_0 : List ParaFault := [⟨"§ 32, stk. 5", "B20230069505 § 34", "missing_para"⟩]
theorem ext_verified_B20230069505_0 : checkExtParaRefsTo DkLaw.D.B20230069505.law extRefs_B20230069505_0 = expectedExtFaults_B20230069505_0 := by decide +kernel

end DkLaw.C.B20050089305
