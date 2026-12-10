import DkLaw.Basic
import DkLaw.D.A20160117829
import DkLaw.D.A20190092829
import DkLaw.D.A20210079429
import DkLaw.D.A20210112229
import DkLaw.D.A20220034130
import DkLaw.D.A20240057229
import DkLaw.D.A20250099529
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20250174129
import DkLaw.D.A20260043229

namespace DkLaw.C.A20220034230
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 21, stk. 2", "A20160117829", "30", 0⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_A20190092829_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20190092829", "64", 2⟩, ⟨"§ 16, stk. 1", "A20190092829", "65", 3⟩, ⟨"§ 16, stk. 1", "A20190092829", "69", 3⟩, ⟨"§ 16, stk. 3", "A20190092829", "64", 0⟩, ⟨"§ 16, stk. 4", "A20190092829", "91", 0⟩, ⟨"§ 16, stk. 4", "A20190092829", "92", 0⟩]
def expectedExtFaults_A20190092829_0 : List ParaFault := []
theorem ext_verified_A20190092829_0 : checkExtParaRefsTo DkLaw.D.A20190092829.law extRefs_A20190092829_0 = expectedExtFaults_A20190092829_0 := by decide +kernel

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"§ 28, stk. 3", "A20210079429", "54", 5⟩, ⟨"§ 30, stk. 1", "A20210079429", "8", 0⟩, ⟨"§ 30, stk. 1", "A20210079429", "76", 0⟩, ⟨"§ 31, stk. 2", "A20210079429", "8", 0⟩, ⟨"§ 31, stk. 2", "A20210079429", "76", 0⟩, ⟨"§ 37", "A20210079429", "8", 0⟩, ⟨"§ 37", "A20210079429", "76", 0⟩, ⟨"§ 58, stk. 1", "A20210079429", "65", 1⟩, ⟨"§ 58, stk. 1", "A20210079429", "65", 2⟩, ⟨"§ 58, stk. 1", "A20210079429", "65", 3⟩, ⟨"§ 58, stk. 1", "A20210079429", "66", 0⟩, ⟨"§ 58, stk. 2", "A20210079429", "64", 2⟩, ⟨"§ 58, stk. 2", "A20210079429", "65", 1⟩, ⟨"§ 58, stk. 2", "A20210079429", "65", 2⟩, ⟨"§ 58, stk. 2", "A20210079429", "65", 3⟩, ⟨"§ 58, stk. 2", "A20210079429", "66", 0⟩, ⟨"§ 58, stk. 2", "A20210079429", "74", 1⟩, ⟨"§ 71, stk. 3", "A20210079429", "19", 2⟩, ⟨"§ 87, stk. 1", "A20210079429", "76", 0⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := [⟨"§ 28, stk. 3", "A20210079429 § 54", "missing_para"⟩]
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 80, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 80, stk. 1", "A20210112229", "7", 0⟩, ⟨"§ 95, stk. 2", "A20210112229", "5", 0⟩, ⟨"§ 95, stk. 2", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20220034130", "4", 0⟩, ⟨"§ 1, stk. 2", "A20220034130", "4", 0⟩, ⟨"§ 1, stk. 3", "A20220034130", "4", 2⟩, ⟨"§ 3, stk. 2", "A20220034130", "170", 0⟩, ⟨"§ 3, stk. 2", "A20220034130", "171", 1⟩, ⟨"§ 13, stk. 1", "A20220034130", "4", 0⟩, ⟨"§ 16, stk. 1", "A20220034130", "157", 2⟩, ⟨"§ 16, stk. 1", "A20220034130", "158", 3⟩, ⟨"§ 16, stk. 1", "A20220034130", "161", 5⟩, ⟨"§ 16, stk. 3", "A20220034130", "157", 0⟩, ⟨"§ 16, stk. 4", "A20220034130", "183", 0⟩, ⟨"§ 16, stk. 4", "A20220034130", "184", 0⟩, ⟨"§ 16, stk. 5", "A20220034130", "157", 0⟩, ⟨"§ 19, stk. 1", "A20220034130", "65", 0⟩, ⟨"§ 19, stk. 1", "A20220034130", "68", 0⟩, ⟨"§ 19, stk. 1", "A20220034130", "69", 0⟩, ⟨"§ 19, stk. 1", "A20220034130", "95", 1⟩, ⟨"§ 22, stk. 1", "A20220034130", "16", 0⟩, ⟨"§ 31, stk. 1", "A20220034130", "108", 2⟩, ⟨"§ 31, stk. 1", "A20220034130", "114", 2⟩, ⟨"§ 31, stk. 1", "A20220034130", "147", 3⟩, ⟨"§ 34, stk. 2", "A20220034130", "119", 0⟩, ⟨"§ 34, stk. 5", "A20220034130", "122", 0⟩, ⟨"§ 43, stk. 1", "A20220034130", "171", 1⟩, ⟨"§ 46, stk. 1", "A20220034130", "171", 1⟩, ⟨"§ 46, stk. 3", "A20220034130", "177", 0⟩, ⟨"§ 46, stk. 3", "A20220034130", "179", 0⟩, ⟨"§ 54, stk. 3", "A20220034130", "120", 0⟩, ⟨"§ 54, stk. 3", "A20220034130", "59", 0⟩, ⟨"§ 54, stk. 3", "A20220034130", "61", 0⟩, ⟨"§ 54, stk. 3", "A20220034130", "62", 0⟩, ⟨"§ 54, stk. 3", "A20220034130", "75", 0⟩, ⟨"§ 54, stk. 3", "A20220034130", "76", 1⟩, ⟨"§ 54, stk. 3", "A20220034130", "122", 0⟩, ⟨"§ 58, stk. 1", "A20220034130", "49", 0⟩, ⟨"§ 58, stk. 1", "A20220034130", "51", 0⟩, ⟨"§ 58, stk. 2", "A20220034130", "25", 3⟩, ⟨"§ 58, stk. 2", "A20220034130", "25", 4⟩, ⟨"§ 59, stk. 1", "A20220034130", "120", 0⟩, ⟨"§ 59, stk. 2", "A20220034130", "121", 0⟩, ⟨"§ 59, stk. 2", "A20220034130", "119", 0⟩, ⟨"§ 59, stk. 3", "A20220034130", "120", 0⟩, ⟨"§ 59, stk. 3", "A20220034130", "122", 0⟩, ⟨"§ 59, stk. 7", "A20220034130", "120", 0⟩, ⟨"§ 59, stk. 7", "A20220034130", "122", 0⟩, ⟨"§ 61", "A20220034130", "120", 0⟩, ⟨"§ 62, stk. 3", "A20220034130", "4", 0⟩, ⟨"§ 63, stk. 1", "A20220034130", "120", 0⟩, ⟨"§ 64", "A20220034130", "120", 0⟩, ⟨"§ 69, stk. 1", "A20220034130", "108", 2⟩, ⟨"§ 69, stk. 1", "A20220034130", "114", 2⟩, ⟨"§ 69, stk. 1", "A20220034130", "147", 3⟩, ⟨"§ 72", "A20220034130", "20", 0⟩, ⟨"§ 72", "A20220034130", "25", 0⟩, ⟨"§ 72", "A20220034130", "69", 0⟩, ⟨"§ 72", "A20220034130", "120", 0⟩, ⟨"§ 74, stk. 1", "A20220034130", "120", 0⟩, ⟨"§ 77", "A20220034130", "1", 5⟩, ⟨"§ 83, stk. 3", "A20220034130", "154", 1⟩, ⟨"§ 84, stk. 1", "A20220034130", "132", 0⟩, ⟨"§ 84, stk. 1", "A20220034130", "133", 0⟩, ⟨"§ 85, stk. 5", "A20220034130", "153", 0⟩, ⟨"§ 85, stk. 5", "A20220034130", "155", 0⟩, ⟨"§ 86, stk. 1", "A20220034130", "153", 0⟩, ⟨"§ 86, stk. 1", "A20220034130", "154", 0⟩, ⟨"§ 86, stk. 5", "A20220034130", "154", 1⟩, ⟨"§ 86, stk. 5", "A20220034130", "194", 0⟩, ⟨"§ 86, stk. 6", "A20220034130", "171", 1⟩, ⟨"§ 88, stk. 1", "A20220034130", "153", 0⟩, ⟨"§ 88, stk. 1", "A20220034130", "155", 0⟩, ⟨"§ 88, stk. 3", "A20220034130", "45", 5⟩, ⟨"§ 88, stk. 5", "A20220034130", "154", 1⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 7, stk. 5", "A20240057229", "41 a", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 57, stk. 1", "A20250099529", "65", 0⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 76, stk. 1", "A20250129429", "163", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 80, stk. 4", "A20250129829", "60", 1⟩, ⟨"§ 80, stk. 4", "A20250129829", "61", 0⟩, ⟨"§ 96, stk. 1", "A20250129829", "60", 1⟩, ⟨"§ 96, stk. 1", "A20250129829", "61", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 45, stk. 1", "A20250174129", "38", 0⟩, ⟨"§ 45, stk. 1", "A20250174129", "43", 0⟩, ⟨"§ 45, stk. 1", "A20250174129", "44", 0⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 67, stk. 2", "A20260043229", "213", 2⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20220034230
