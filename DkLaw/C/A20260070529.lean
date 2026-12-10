import DkLaw.Basic
import DkLaw.D.A20130059530
import DkLaw.D.A20140045929
import DkLaw.D.A20230054229
import DkLaw.D.A20240015229
import DkLaw.D.A20240032729
import DkLaw.D.A20240098229
import DkLaw.D.A20240144530

namespace DkLaw.C.A20260070529
open DkLaw

def extRefs_A20130059530_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20130059530", "3", 5⟩, ⟨"§ 9, stk. 5", "A20130059530", "3", 1⟩]
def expectedExtFaults_A20130059530_0 : List ParaFault := []
theorem ext_verified_A20130059530_0 : checkExtParaRefsTo DkLaw.D.A20130059530.law extRefs_A20130059530_0 = expectedExtFaults_A20130059530_0 := by decide +kernel

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 12, stk. 10", "A20140045929", "5", 1⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20230054229_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20230054229", "18", 2⟩]
def expectedExtFaults_A20230054229_0 : List ParaFault := []
theorem ext_verified_A20230054229_0 : checkExtParaRefsTo DkLaw.D.A20230054229.law extRefs_A20230054229_0 = expectedExtFaults_A20230054229_0 := by decide +kernel

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20240015229", "3", 3⟩, ⟨"§ 9, stk. 1", "A20240015229", "3", 4⟩, ⟨"§ 9, stk. 1", "A20240015229", "3", 5⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

def extRefs_A20240032729_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20240032729", "6", 3⟩]
def expectedExtFaults_A20240032729_0 : List ParaFault := []
theorem ext_verified_A20240032729_0 : checkExtParaRefsTo DkLaw.D.A20240032729.law extRefs_A20240032729_0 = expectedExtFaults_A20240032729_0 := by decide +kernel

def extRefs_A20240098229_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20240098229", "4 a", 1⟩, ⟨"§ 9, stk. 1", "A20240098229", "4 a", 2⟩, ⟨"§ 9, stk. 1", "A20240098229", "4 a", 3⟩, ⟨"§ 9, stk. 1", "A20240098229", "4 a", 4⟩, ⟨"§ 9, stk. 1", "A20240098229", "4 a", 5⟩]
def expectedExtFaults_A20240098229_0 : List ParaFault := []
theorem ext_verified_A20240098229_0 : checkExtParaRefsTo DkLaw.D.A20240098229.law extRefs_A20240098229_0 = expectedExtFaults_A20240098229_0 := by decide +kernel

def extRefs_A20240144530_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20240144530", "2", 0⟩]
def expectedExtFaults_A20240144530_0 : List ParaFault := []
theorem ext_verified_A20240144530_0 : checkExtParaRefsTo DkLaw.D.A20240144530.law extRefs_A20240144530_0 = expectedExtFaults_A20240144530_0 := by decide +kernel

end DkLaw.C.A20260070529
