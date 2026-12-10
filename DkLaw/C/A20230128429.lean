import DkLaw.Basic
import DkLaw.D.A20200135329
import DkLaw.D.A20220002929
import DkLaw.D.A20240020929
import DkLaw.D.A20250060429
import DkLaw.D.A20250064929
import DkLaw.D.A20250129429
import DkLaw.D.A20260054429

namespace DkLaw.C.A20230128429
open DkLaw

def extRefs_A20200135329_0 : List ExtParaRef := [⟨"§ 11, stk. 11", "A20200135329", "7", 6⟩, ⟨"§ 11, stk. 11", "A20200135329", "7", 7⟩, ⟨"§ 11, stk. 11", "A20200135329", "7 b", 1⟩, ⟨"§ 11, stk. 11", "A20200135329", "7 b", 2⟩, ⟨"§ 11, stk. 11", "A20200135329", "7 b", 3⟩, ⟨"§ 11, stk. 11", "A20200135329", "7 b", 4⟩, ⟨"§ 11 f, stk. 4", "A20200135329", "7", 6⟩, ⟨"§ 11 f, stk. 4", "A20200135329", "7", 7⟩, ⟨"§ 11 f, stk. 4", "A20200135329", "7 b", 1⟩, ⟨"§ 11 f, stk. 4", "A20200135329", "7 b", 2⟩, ⟨"§ 11 f, stk. 4", "A20200135329", "7 b", 3⟩, ⟨"§ 11 f, stk. 4", "A20200135329", "7 b", 4⟩]
def expectedExtFaults_A20200135329_0 : List ParaFault := []
theorem ext_verified_A20200135329_0 : checkExtParaRefsTo DkLaw.D.A20200135329.law extRefs_A20200135329_0 = expectedExtFaults_A20200135329_0 := by decide +kernel

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 11 b, stk. 1", "A20220002929", "4", 0⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := []
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 11, stk. 5", "A20240020929", "37", 7⟩, ⟨"§ 11, stk. 5", "A20240020929", "37", 8⟩, ⟨"§ 11 a, stk. 6", "A20240020929", "38", 4⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20250060429_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20250060429", "32 a", 0⟩, ⟨"§ 11, stk. 11", "A20250060429", "9", 4⟩, ⟨"§ 11, stk. 11", "A20250060429", "9", 5⟩, ⟨"§ 11, stk. 11", "A20250060429", "9 a", 1⟩, ⟨"§ 11, stk. 11", "A20250060429", "9 a", 2⟩, ⟨"§ 11, stk. 11", "A20250060429", "9 a", 3⟩, ⟨"§ 11, stk. 11", "A20250060429", "9 a", 4⟩, ⟨"§ 11 f, stk. 4", "A20250060429", "9", 4⟩, ⟨"§ 11 f, stk. 4", "A20250060429", "9", 5⟩, ⟨"§ 11 f, stk. 4", "A20250060429", "9 a", 1⟩, ⟨"§ 11 f, stk. 4", "A20250060429", "9 a", 2⟩, ⟨"§ 11 f, stk. 4", "A20250060429", "9 a", 3⟩, ⟨"§ 11 f, stk. 4", "A20250060429", "9 a", 4⟩]
def expectedExtFaults_A20250060429_0 : List ParaFault := []
theorem ext_verified_A20250060429_0 : checkExtParaRefsTo DkLaw.D.A20250060429.law extRefs_A20250060429_0 = expectedExtFaults_A20250060429_0 := by decide +kernel

def extRefs_A20250064929_0 : List ExtParaRef := [⟨"§ 11, stk. 11", "A20250064929", "8", 4⟩, ⟨"§ 11, stk. 11", "A20250064929", "8", 5⟩, ⟨"§ 11, stk. 11", "A20250064929", "8 a", 1⟩, ⟨"§ 11, stk. 11", "A20250064929", "8 a", 2⟩, ⟨"§ 11, stk. 11", "A20250064929", "8 a", 3⟩, ⟨"§ 11, stk. 11", "A20250064929", "8 a", 4⟩, ⟨"§ 11 f, stk. 4", "A20250064929", "8", 4⟩, ⟨"§ 11 f, stk. 4", "A20250064929", "8", 5⟩, ⟨"§ 11 f, stk. 4", "A20250064929", "8 a", 1⟩, ⟨"§ 11 f, stk. 4", "A20250064929", "8 a", 2⟩, ⟨"§ 11 f, stk. 4", "A20250064929", "8 a", 3⟩, ⟨"§ 11 f, stk. 4", "A20250064929", "8 a", 4⟩]
def expectedExtFaults_A20250064929_0 : List ParaFault := []
theorem ext_verified_A20250064929_0 : checkExtParaRefsTo DkLaw.D.A20250064929.law extRefs_A20250064929_0 = expectedExtFaults_A20250064929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 15, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260054429", "19", 0⟩, ⟨"§ 4, stk. 2", "A20260054429", "19", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.A20230128429
