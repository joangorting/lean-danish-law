import DkLaw.Basic
import DkLaw.D.A20150112329
import DkLaw.D.A20210112229
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260043329

namespace DkLaw.C.A20210051029
open DkLaw

def extRefs_A20150112329_0 : List ExtParaRef := [⟨"§ 44", "A20150112329", "2", 0⟩, ⟨"§ 44", "A20150112329", "5", 0⟩]
def expectedExtFaults_A20150112329_0 : List ParaFault := []
theorem ext_verified_A20150112329_0 : checkExtParaRefsTo DkLaw.D.A20150112329.law extRefs_A20150112329_0 = expectedExtFaults_A20150112329_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 6, stk. 1", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20250129429", "78", 2⟩, ⟨"§ 11, stk. 1", "A20250129429", "79", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 18", "A20250129829", "130", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 62 a, stk. 1", "A20260043329", "6", 0⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

end DkLaw.C.A20210051029
