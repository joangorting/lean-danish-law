import DkLaw.Basic
import DkLaw.D.A20180043830
import DkLaw.D.A20250105429
import DkLaw.D.B20260112605

namespace DkLaw.C.B20230085405
open DkLaw

def extRefs_A20180043830_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20180043830", "1", 1⟩, ⟨"§ 1, stk. 1", "A20180043830", "1", 2⟩, ⟨"§ 1, stk. 1", "A20180043830", "1", 3⟩, ⟨"§ 1, stk. 1", "A20180043830", "1", 4⟩, ⟨"§ 4, stk. 1", "A20180043830", "1", 1⟩, ⟨"§ 4, stk. 1", "A20180043830", "1", 2⟩, ⟨"§ 4, stk. 1", "A20180043830", "1", 3⟩, ⟨"§ 4, stk. 2", "A20180043830", "1", 4⟩, ⟨"§ 7, stk. 1", "A20180043830", "1", 1⟩, ⟨"§ 7, stk. 1", "A20180043830", "1", 2⟩, ⟨"§ 7, stk. 1", "A20180043830", "1", 3⟩, ⟨"§ 7, stk. 1", "A20180043830", "1", 4⟩, ⟨"Indledning (hjemmel)", "A20180043830", "1", 5⟩]
def expectedExtFaults_A20180043830_0 : List ParaFault := []
theorem ext_verified_A20180043830_0 : checkExtParaRefsTo DkLaw.D.A20180043830.law extRefs_A20180043830_0 = expectedExtFaults_A20180043830_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_B20260112605_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "B20260112605", "12", 0⟩]
def expectedExtFaults_B20260112605_0 : List ParaFault := []
theorem ext_verified_B20260112605_0 : checkExtParaRefsTo DkLaw.D.B20260112605.law extRefs_B20260112605_0 = expectedExtFaults_B20260112605_0 := by decide +kernel

end DkLaw.C.B20230085405
