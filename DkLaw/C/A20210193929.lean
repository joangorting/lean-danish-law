import DkLaw.Basic
import DkLaw.D.A20230109129
import DkLaw.D.A20240043529
import DkLaw.D.A20240114929
import DkLaw.D.A20260084229

namespace DkLaw.C.A20210193929
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 12 a", "A20230109129", "38", 0⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 5 u, stk. 2", "A20240043529", "103", 0⟩, ⟨"§ 11, stk. 4", "A20240043529", "105", 0⟩, ⟨"§ 11, stk. 4", "A20240043529", "106", 0⟩, ⟨"§ 11, stk. 4", "A20240043529", "100", 0⟩, ⟨"§ 13", "A20240043529", "103", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 5 s, stk. 2", "A20240114929", "37", 0⟩, ⟨"§ 5 s, stk. 2", "A20240114929", "38", 0⟩, ⟨"§ 5 s, stk. 2", "A20240114929", "40", 0⟩, ⟨"§ 14 c, stk. 1", "A20240114929", "21", 0⟩, ⟨"§ 14 c, stk. 1", "A20240114929", "26", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 14 c, stk. 1", "A20260084229", "19", 0⟩, ⟨"§ 14 c, stk. 7", "A20260084229", "65", 4⟩, ⟨"§ 14 c, stk. 7", "A20260084229", "66", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20210193929
