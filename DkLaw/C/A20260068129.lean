import DkLaw.Basic
import DkLaw.D.A20020071229
import DkLaw.D.A20130059530
import DkLaw.D.A20170100229
import DkLaw.D.A20240015229
import DkLaw.D.A20250129829

namespace DkLaw.C.A20260068129
open DkLaw

def extRefs_A20020071229_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20020071229", "6", 0⟩, ⟨"§ 5, stk. 1", "A20020071229", "1", 0⟩]
def expectedExtFaults_A20020071229_0 : List ParaFault := []
theorem ext_verified_A20020071229_0 : checkExtParaRefsTo DkLaw.D.A20020071229.law extRefs_A20020071229_0 = expectedExtFaults_A20020071229_0 := by decide +kernel

def extRefs_A20130059530_0 : List ExtParaRef := [⟨"§ 5 a, stk. 1", "A20130059530", "3", 1⟩, ⟨"§ 5 a, stk. 1", "A20130059530", "3", 2⟩]
def expectedExtFaults_A20130059530_0 : List ParaFault := []
theorem ext_verified_A20130059530_0 : checkExtParaRefsTo DkLaw.D.A20130059530.law extRefs_A20130059530_0 = expectedExtFaults_A20130059530_0 := by decide +kernel

def extRefs_A20170100229_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20170100229", "7", 0⟩, ⟨"§ 5, stk. 1", "A20170100229", "9", 1⟩, ⟨"§ 5, stk. 1", "A20170100229", "1", 0⟩]
def expectedExtFaults_A20170100229_0 : List ParaFault := []
theorem ext_verified_A20170100229_0 : checkExtParaRefsTo DkLaw.D.A20170100229.law extRefs_A20170100229_0 = expectedExtFaults_A20170100229_0 := by decide +kernel

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20240015229", "5", 0⟩, ⟨"§ 6, stk. 1", "A20240015229", "16", 0⟩, ⟨"§ 6, stk. 1", "A20240015229", "19", 0⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 10 d, stk. 2", "A20250129829", "834", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20260068129
