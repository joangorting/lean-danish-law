import DkLaw.Basic
import DkLaw.D.A20230109129
import DkLaw.D.A20240043529
import DkLaw.D.A20250033129
import DkLaw.D.A20250056929

namespace DkLaw.C.A20250053629
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 12", "A20230109129", "38", 0⟩, ⟨"§ 25 a", "A20230109129", "30", 0⟩, ⟨"§ 25 a", "A20230109129", "2", 0⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 22, stk. 4", "A20240043529", "105", 0⟩, ⟨"§ 22, stk. 4", "A20240043529", "106", 0⟩, ⟨"§ 22, stk. 4", "A20240043529", "103", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250033129", "148", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20250056929_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250056929", "8", 4⟩]
def expectedExtFaults_A20250056929_0 : List ParaFault := []
theorem ext_verified_A20250056929_0 : checkExtParaRefsTo DkLaw.D.A20250056929.law extRefs_A20250056929_0 = expectedExtFaults_A20250056929_0 := by decide +kernel

end DkLaw.C.A20250053629
