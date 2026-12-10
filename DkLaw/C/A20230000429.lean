import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20230146129
import DkLaw.D.A20240014729
import DkLaw.D.A20240057229
import DkLaw.D.A20240103129
import DkLaw.D.A20240123029
import DkLaw.D.A20250024529

namespace DkLaw.C.A20230000429
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 48, stk. 3", "A20160171530", "3", 1⟩, ⟨"§ 48, stk. 4", "A20160171530", "3", 1⟩, ⟨"§ 49, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 49, stk. 2", "A20160171530", "3", 1⟩, ⟨"§ 52, stk. 1", "A20160171530", "21", 2⟩, ⟨"§ 52, stk. 1", "A20160171530", "21", 3⟩, ⟨"§ 52, stk. 1", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20230146129_0 : List ExtParaRef := [⟨"§ 57, stk. 6", "A20230146129", "28 a", 0⟩]
def expectedExtFaults_A20230146129_0 : List ParaFault := []
theorem ext_verified_A20230146129_0 : checkExtParaRefsTo DkLaw.D.A20230146129.law extRefs_A20230146129_0 = expectedExtFaults_A20230146129_0 := by decide +kernel

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 57, stk. 10", "A20240014729", "24 a", 0⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := [⟨"§ 57, stk. 10", "A20240014729 § 24 a", "missing_para"⟩]
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 48, stk. 3", "A20240057229", "58", 1⟩, ⟨"§ 48, stk. 4", "A20240057229", "58", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 57, stk. 5", "A20240103129", "26", 0⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := [⟨"§ 57, stk. 5", "A20240103129 § 26", "repealed_para"⟩]
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "A20240123029", "7", 0⟩, ⟨"§ 57, stk. 9", "A20240123029", "23", 0⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := [⟨"§ 57, stk. 9", "A20240123029 § 23", "repealed_para"⟩]
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"§ 49, stk. 3", "A20250024529", "21", 0⟩, ⟨"§ 49, stk. 3", "A20250024529", "25", 0⟩, ⟨"§ 49, stk. 3", "A20250024529", "3", 1⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := []
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

end DkLaw.C.A20230000429
