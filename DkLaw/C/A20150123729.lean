import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20150123829
import DkLaw.D.A20210134729
import DkLaw.D.A20210180729

namespace DkLaw.C.A20150123729
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 24, stk. 2", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20150123829_0 : List ExtParaRef := [⟨"§ 29, stk. 2", "A20150123829", "2", 2⟩, ⟨"§ 29, stk. 3", "A20150123829", "8", 0⟩]
def expectedExtFaults_A20150123829_0 : List ParaFault := []
theorem ext_verified_A20150123829_0 : checkExtParaRefsTo DkLaw.D.A20150123829.law extRefs_A20150123829_0 = expectedExtFaults_A20150123829_0 := by decide +kernel

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"§ 103, stk. 3", "A20210134729", "61", 0⟩, ⟨"§ 104, stk. 1", "A20210134729", "5", 0⟩, ⟨"§ 104, stk. 1", "A20210134729", "10", 0⟩, ⟨"§ 104, stk. 1", "A20210134729", "11", 2⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := []
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 102, stk. 3", "A20210180729", "2", 0⟩, ⟨"§ 103, stk. 3", "A20210180729", "2", 0⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

end DkLaw.C.A20150123729
