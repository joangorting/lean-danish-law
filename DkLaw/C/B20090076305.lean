import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250030729
import DkLaw.D.A20260028529
import DkLaw.D.A20260043229

namespace DkLaw.C.B20090076305
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 23, stk. 2", "A20210112229", "5", 0⟩, ⟨"§ 23, stk. 2", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250030729_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20250030729", "17", 0⟩]
def expectedExtFaults_A20250030729_0 : List ParaFault := []
theorem ext_verified_A20250030729_0 : checkExtParaRefsTo DkLaw.D.A20250030729.law extRefs_A20250030729_0 = expectedExtFaults_A20250030729_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20260028529", "9", 2⟩, ⟨"§ 5, stk. 4", "A20260028529", "49 b", 4⟩, ⟨"§ 5, stk. 6", "A20260028529", "49 b", 4⟩, ⟨"§ 6, stk. 1", "A20260028529", "49 b", 2⟩, ⟨"§ 12, stk. 6", "A20260028529", "49 c", 2⟩, ⟨"§ 13, stk. 1", "A20260028529", "49 d", 2⟩, ⟨"§ 13, stk. 1", "A20260028529", "49 d", 3⟩, ⟨"§ 13, stk. 1", "A20260028529", "49 d", 7⟩, ⟨"§ 13, stk. 1", "A20260028529", "49 d", 8⟩, ⟨"§ 14, stk. 4", "A20260028529", "49 d", 2⟩, ⟨"§ 14, stk. 4", "A20260028529", "49 d", 3⟩, ⟨"§ 14, stk. 4", "A20260028529", "49 d", 7⟩, ⟨"§ 14, stk. 4", "A20260028529", "49 d", 8⟩, ⟨"§ 16, stk. 1", "A20260028529", "49 d", 5⟩, ⟨"§ 16, stk. 2", "A20260028529", "49 c", 3⟩, ⟨"§ 16, stk. 2", "A20260028529", "49 c", 4⟩, ⟨"§ 16, stk. 4", "A20260028529", "49 c", 4⟩, ⟨"§ 17, stk. 4", "A20260028529", "49 d", 2⟩, ⟨"§ 18, stk. 1", "A20260028529", "49 d", 2⟩, ⟨"§ 21", "A20260028529", "49 d", 2⟩, ⟨"§ 21", "A20260028529", "16", 2⟩, ⟨"§ 23, stk. 2", "A20260028529", "49 e", 3⟩, ⟨"§ 23, stk. 3", "A20260028529", "49 d", 2⟩, ⟨"§ 23, stk. 3", "A20260028529", "49 d", 3⟩, ⟨"§ 26", "A20260028529", "36", 0⟩, ⟨"§ 31, stk. 2", "A20260028529", "15", 3⟩, ⟨"§ 31, stk. 2", "A20260028529", "8", 2⟩, ⟨"§ 34, stk. 2", "A20260028529", "8", 2⟩, ⟨"§ 35, stk. 1", "A20260028529", "50 c", 1⟩, ⟨"§ 35, stk. 3", "A20260028529", "50 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260028529", "50", 1⟩, ⟨"Indledning (hjemmel)", "A20260028529", "50 f", 2⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 17, stk. 3", "A20260043229", "30", 0⟩, ⟨"§ 17, stk. 3", "A20260043229", "31", 0⟩, ⟨"§ 18, stk. 2", "A20260043229", "7", 0⟩, ⟨"§ 18, stk. 2", "A20260043229", "8", 0⟩, ⟨"§ 18, stk. 2", "A20260043229", "30", 0⟩, ⟨"§ 18, stk. 2", "A20260043229", "31", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20090076305
