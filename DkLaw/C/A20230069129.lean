import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20230105129
import DkLaw.D.A20240043529
import DkLaw.D.A20240092329
import DkLaw.D.A20240092729

namespace DkLaw.C.A20230069129
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 44, stk. 9", "A20160171530", "21", 2⟩, ⟨"§ 44, stk. 9", "A20160171530", "21", 3⟩, ⟨"§ 44, stk. 9", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20230105129_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20230105129", "3", 2⟩, ⟨"§ 6, stk. 2", "A20230105129", "3", 3⟩]
def expectedExtFaults_A20230105129_0 : List ParaFault := []
theorem ext_verified_A20230105129_0 : checkExtParaRefsTo DkLaw.D.A20230105129.law extRefs_A20230105129_0 = expectedExtFaults_A20230105129_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 33, stk. 2", "A20240043529", "98", 0⟩, ⟨"§ 33, stk. 2", "A20240043529", "104", 0⟩, ⟨"§ 33, stk. 2", "A20240043529", "112", 0⟩, ⟨"§ 33, stk. 2", "A20240043529", "122", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 37 a", "A20240092329", "7", 0⟩, ⟨"§ 37 a", "A20240092329", "10", 0⟩, ⟨"§ 37 a", "A20240092329", "11", 0⟩, ⟨"§ 37 h, stk. 4", "A20240092329", "52", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 37, stk. 1", "A20240092729", "26", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.A20230069129
