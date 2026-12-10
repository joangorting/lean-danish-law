import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20230069229
import DkLaw.D.A20240043529
import DkLaw.D.A20240114929
import DkLaw.D.A20260084229

namespace DkLaw.C.A20170012629
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 36", "A20160171530", "3", 1⟩, ⟨"§ 38, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 38, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 38, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20230069229_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20230069229", "36", 0⟩]
def expectedExtFaults_A20230069229_0 : List ParaFault := []
theorem ext_verified_A20230069229_0 : checkExtParaRefsTo DkLaw.D.A20230069229.law extRefs_A20230069229_0 = expectedExtFaults_A20230069229_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 33, stk. 3", "A20240043529", "57", 0⟩, ⟨"§ 33, stk. 3", "A20240043529", "58", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20240114929", "10", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20260084229", "16", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20170012629
