import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250045729
import DkLaw.D.A20250129829

namespace DkLaw.C.B20200203305
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 6", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "145", 6⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129829", "144", 1⟩, ⟨"§ 1, stk. 2", "A20250129829", "145", 1⟩, ⟨"§ 1, stk. 2", "A20250129829", "145", 2⟩, ⟨"§ 1, stk. 2", "A20250129829", "145", 3⟩, ⟨"§ 1, stk. 2", "A20250129829", "145", 4⟩, ⟨"§ 1, stk. 2", "A20250129829", "145", 5⟩, ⟨"§ 5", "A20250129829", "145", 4⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20250129829 § 145", "repealed_para"⟩, ⟨"§ 1, stk. 2", "A20250129829 § 145", "repealed_para"⟩, ⟨"§ 1, stk. 2", "A20250129829 § 145", "repealed_para"⟩, ⟨"§ 1, stk. 2", "A20250129829 § 145", "repealed_para"⟩, ⟨"§ 1, stk. 2", "A20250129829 § 145", "repealed_para"⟩, ⟨"§ 5", "A20250129829 § 145", "repealed_para"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20200203305
