import DkLaw.Basic
import DkLaw.D.A20210068629
import DkLaw.D.A20260080529
import DkLaw.D.A20260095329

namespace DkLaw.C.A20250113629
open DkLaw

def extRefs_A20210068629_0 : List ExtParaRef := [⟨"§ 11, stk. 7", "A20210068629", "5", 1⟩]
def expectedExtFaults_A20210068629_0 : List ParaFault := []
theorem ext_verified_A20210068629_0 : checkExtParaRefsTo DkLaw.D.A20210068629.law extRefs_A20210068629_0 = expectedExtFaults_A20210068629_0 := by decide +kernel

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 10 a, stk. 1", "A20260080529", "11", 0⟩, ⟨"§ 10 a, stk. 1", "A20260080529", "17", 0⟩, ⟨"§ 11, stk. 2", "A20260080529", "17", 0⟩, ⟨"§ 11, stk. 7", "A20260080529", "2", 0⟩, ⟨"§ 12", "A20260080529", "13", 1⟩, ⟨"§ 12", "A20260080529", "13", 2⟩, ⟨"§ 25, stk. 1", "A20260080529", "44", 0⟩, ⟨"§ 25, stk. 2", "A20260080529", "47 a", 2⟩, ⟨"§ 25, stk. 2", "A20260080529", "47 a", 3⟩, ⟨"§ 25, stk. 2", "A20260080529", "47 a", 4⟩, ⟨"§ 26, stk. 2", "A20260080529", "54", 0⟩, ⟨"§ 26, stk. 2", "A20260080529", "58", 4⟩, ⟨"§ 29, stk. 1", "A20260080529", "48", 1⟩, ⟨"§ 44", "A20260080529", "104", 0⟩, ⟨"§ 45", "A20260080529", "105", 0⟩, ⟨"§ 46, stk. 1", "A20260080529", "25", 1⟩, ⟨"§ 46, stk. 1", "A20260080529", "51", 0⟩, ⟨"§ 46, stk. 1", "A20260080529", "26", 1⟩, ⟨"§ 46, stk. 1", "A20260080529", "62", 0⟩, ⟨"§ 46, stk. 2", "A20260080529", "11 c", 0⟩, ⟨"§ 46, stk. 2", "A20260080529", "25", 1⟩, ⟨"§ 46, stk. 2", "A20260080529", "51", 2⟩, ⟨"§ 46, stk. 2", "A20260080529", "26", 1⟩, ⟨"§ 46, stk. 2", "A20260080529", "62", 2⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := [⟨"§ 46, stk. 2", "A20260080529 § 11 c", "missing_para"⟩]
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260095329", "22", 0⟩, ⟨"§ 3, stk. 3", "A20260095329", "23", 0⟩, ⟨"§ 3, stk. 3", "A20260095329", "25 c", 0⟩, ⟨"§ 3, stk. 3", "A20260095329", "25", 0⟩, ⟨"§ 3, stk. 3", "A20260095329", "25 b", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.A20250113629
