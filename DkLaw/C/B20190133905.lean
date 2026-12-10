import DkLaw.Basic
import DkLaw.D.A20210114829
import DkLaw.D.A20210144529
import DkLaw.D.A20250002629
import DkLaw.D.A20250150029

namespace DkLaw.C.B20190133905
open DkLaw

def extRefs_A20210114829_0 : List ExtParaRef := [⟨"§ 2", "A20210114829", "4 a", 5⟩, ⟨"Indledning (hjemmel)", "A20210114829", "4 a", 7⟩]
def expectedExtFaults_A20210114829_0 : List ParaFault := []
theorem ext_verified_A20210114829_0 : checkExtParaRefsTo DkLaw.D.A20210114829.law extRefs_A20210114829_0 = expectedExtFaults_A20210114829_0 := by decide +kernel

def extRefs_A20210144529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210144529", "11 a", 7⟩]
def expectedExtFaults_A20210144529_0 : List ParaFault := []
theorem ext_verified_A20210144529_0 : checkExtParaRefsTo DkLaw.D.A20210144529.law extRefs_A20210144529_0 = expectedExtFaults_A20210144529_0 := by decide +kernel

def extRefs_A20250002629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250002629", "18", 5⟩, ⟨"§ 1, stk. 1", "A20250002629", "11 a", 5⟩, ⟨"§ 2", "A20250002629", "18", 5⟩, ⟨"§ 2", "A20250002629", "11 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250002629", "18", 7⟩]
def expectedExtFaults_A20250002629_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20250002629 § 11 a", "missing_para"⟩, ⟨"§ 2", "A20250002629 § 11 a", "missing_para"⟩]
theorem ext_verified_A20250002629_0 : checkExtParaRefsTo DkLaw.D.A20250002629.law extRefs_A20250002629_0 = expectedExtFaults_A20250002629_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250150029", "8 a", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20190133905
