import DkLaw.Basic
import DkLaw.D.A20130068029
import DkLaw.D.A20140033329
import DkLaw.D.A20200128129
import DkLaw.D.A20210051029
import DkLaw.D.A20210112229
import DkLaw.D.A20240116229
import DkLaw.D.A20250063229
import DkLaw.D.A20250129829

namespace DkLaw.C.A20260028529
open DkLaw

def extRefs_A20130068029_0 : List ExtParaRef := [⟨"§ 49 d, stk. 2", "A20130068029", "1", 0⟩]
def expectedExtFaults_A20130068029_0 : List ParaFault := []
theorem ext_verified_A20130068029_0 : checkExtParaRefsTo DkLaw.D.A20130068029.law extRefs_A20130068029_0 = expectedExtFaults_A20130068029_0 := by decide +kernel

def extRefs_A20140033329_0 : List ExtParaRef := [⟨"§ 27 a, stk. 1", "A20140033329", "15", 1⟩, ⟨"§ 27 a, stk. 2", "A20140033329", "16", 0⟩, ⟨"§ 27 a, stk. 2", "A20140033329", "17", 0⟩]
def expectedExtFaults_A20140033329_0 : List ParaFault := []
theorem ext_verified_A20140033329_0 : checkExtParaRefsTo DkLaw.D.A20140033329.law extRefs_A20140033329_0 = expectedExtFaults_A20140033329_0 := by decide +kernel

def extRefs_A20200128129_0 : List ExtParaRef := [⟨"§ 42 k, stk. 4", "A20200128129", "4 a", 0⟩]
def expectedExtFaults_A20200128129_0 : List ParaFault := []
theorem ext_verified_A20200128129_0 : checkExtParaRefsTo DkLaw.D.A20200128129.law extRefs_A20200128129_0 = expectedExtFaults_A20200128129_0 := by decide +kernel

def extRefs_A20210051029_0 : List ExtParaRef := [⟨"§ 49 d, stk. 2", "A20210051029", "6", 0⟩]
def expectedExtFaults_A20210051029_0 : List ParaFault := []
theorem ext_verified_A20210051029_0 : checkExtParaRefsTo DkLaw.D.A20210051029.law extRefs_A20210051029_0 = expectedExtFaults_A20210051029_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 48, stk. 1", "A20210112229", "6", 0⟩, ⟨"§ 49 d, stk. 7", "A20210112229", "5", 0⟩, ⟨"§ 49 d, stk. 7", "A20210112229", "7", 0⟩, ⟨"§ 49 e, stk. 3", "A20210112229", "5", 0⟩, ⟨"§ 49 e, stk. 3", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 47 e, stk. 1", "A20240116229", "2", 0⟩, ⟨"§ 53, stk. 1", "A20240116229", "153", 0⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20250063229_0 : List ExtParaRef := [⟨"§ 47 c, stk. 4", "A20250063229", "1", 0⟩, ⟨"§ 47 c, stk. 4", "A20250063229", "22", 0⟩, ⟨"§ 47 c, stk. 4", "A20250063229", "24", 0⟩]
def expectedExtFaults_A20250063229_0 : List ParaFault := []
theorem ext_verified_A20250063229_0 : checkExtParaRefsTo DkLaw.D.A20250063229.law extRefs_A20250063229_0 = expectedExtFaults_A20250063229_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 49 d, stk. 2", "A20250129829", "119", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20260028529
