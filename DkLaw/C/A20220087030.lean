import DkLaw.Basic
import DkLaw.D.A20190081729
import DkLaw.D.A20240057229
import DkLaw.D.A20250129829
import DkLaw.D.A20250153929
import DkLaw.D.A20250154129
import DkLaw.D.A20260020729
import DkLaw.D.A20260043229

namespace DkLaw.C.A20220087030
open DkLaw

def extRefs_A20190081729_0 : List ExtParaRef := [⟨"§ 1", "A20190081729", "7 c", 0⟩]
def expectedExtFaults_A20190081729_0 : List ParaFault := []
theorem ext_verified_A20190081729_0 : checkExtParaRefsTo DkLaw.D.A20190081729.law extRefs_A20190081729_0 = expectedExtFaults_A20190081729_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20240057229", "41 a", 0⟩, ⟨"§ 7, stk. 4", "A20240057229", "41 a", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 13, stk. 4", "A20250129829", "578", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20250153929_0 : List ExtParaRef := [⟨"§ 1", "A20250153929", "8 a", 2⟩]
def expectedExtFaults_A20250153929_0 : List ParaFault := []
theorem ext_verified_A20250153929_0 : checkExtParaRefsTo DkLaw.D.A20250153929.law extRefs_A20250153929_0 = expectedExtFaults_A20250153929_0 := by decide +kernel

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"§ 1", "A20250154129", "5", 1⟩, ⟨"§ 7, stk. 2", "A20250154129", "10", 0⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 2, stk. 5", "A20260020729", "160 n", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "43", 2⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20220087030
