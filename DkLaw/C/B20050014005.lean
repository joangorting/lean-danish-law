import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20240092729
import DkLaw.D.A20250101729
import DkLaw.D.B20230069505

namespace DkLaw.C.B20050014005
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 83, stk. 3", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 52, stk. 1", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 57, stk. 5", "A20250101729", "29 e", 0⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

def extRefs_B20230069505_0 : List ExtParaRef := [⟨"§ 65, stk. 5", "B20230069505", "2", 1⟩, ⟨"§ 65, stk. 5", "B20230069505", "61", 0⟩]
def expectedExtFaults_B20230069505_0 : List ParaFault := [⟨"§ 65, stk. 5", "B20230069505 § 61", "missing_para"⟩]
theorem ext_verified_B20230069505_0 : checkExtParaRefsTo DkLaw.D.B20230069505.law extRefs_B20230069505_0 = expectedExtFaults_B20230069505_0 := by decide +kernel

end DkLaw.C.B20050014005
