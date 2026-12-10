import DkLaw.Basic
import DkLaw.D.A20170001929
import DkLaw.D.A20210258430
import DkLaw.D.A20230020529
import DkLaw.D.A20250003229
import DkLaw.D.B20200172105
import DkLaw.D.B20250157105

namespace DkLaw.C.B20220042205
open DkLaw

def extRefs_A20170001929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170001929", "11", 1⟩]
def expectedExtFaults_A20170001929_0 : List ParaFault := []
theorem ext_verified_A20170001929_0 : checkExtParaRefsTo DkLaw.D.A20170001929.law extRefs_A20170001929_0 = expectedExtFaults_A20170001929_0 := by decide +kernel

def extRefs_A20210258430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210258430", "13", 1⟩]
def expectedExtFaults_A20210258430_0 : List ParaFault := []
theorem ext_verified_A20210258430_0 : checkExtParaRefsTo DkLaw.D.A20210258430.law extRefs_A20210258430_0 = expectedExtFaults_A20210258430_0 := by decide +kernel

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230020529", "110", 3⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20250003229", "52", 0⟩, ⟨"§ 8, stk. 1", "A20250003229", "52 a", 0⟩, ⟨"§ 8, stk. 1", "A20250003229", "61", 0⟩, ⟨"§ 8, stk. 2", "A20250003229", "54", 5⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

def extRefs_B20200172105_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "B20200172105", "24", 0⟩]
def expectedExtFaults_B20200172105_0 : List ParaFault := [⟨"§ 5, stk. 1", "B20200172105 § 24", "missing_para"⟩]
theorem ext_verified_B20200172105_0 : checkExtParaRefsTo DkLaw.D.B20200172105.law extRefs_B20200172105_0 = expectedExtFaults_B20200172105_0 := by decide +kernel

def extRefs_B20250157105_0 : List ExtParaRef := [⟨"§ 6", "B20250157105", "2", 0⟩]
def expectedExtFaults_B20250157105_0 : List ParaFault := []
theorem ext_verified_B20250157105_0 : checkExtParaRefsTo DkLaw.D.B20250157105.law extRefs_B20250157105_0 = expectedExtFaults_B20250157105_0 := by decide +kernel

end DkLaw.C.B20220042205
